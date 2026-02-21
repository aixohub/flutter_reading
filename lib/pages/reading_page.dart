import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/book.dart';
import '../theme/app_theme.dart';

class ReadingPage extends StatefulWidget {
  final Book book;

  const ReadingPage({super.key, required this.book});

  @override
  State<ReadingPage> createState() => _ReadingPageState();
}

class _ReadingPageState extends State<ReadingPage>
    with TickerProviderStateMixin {
  bool _showControls = false;
  double _fontSize = 18.0;
  double _lineHeight = 1.8;
  int _currentPage = 0;
  late PageController _pageController;
  late List<String> _pages;

  // 主题模式
  int _themeIndex = 0;
  final List<Map<String, dynamic>> _themes = [
    {'name': '默认', 'bg': const Color(0xFFF5ECD7), 'text': const Color(0xFF333333)},
    {'name': '白色', 'bg': Colors.white, 'text': const Color(0xFF333333)},
    {'name': '绿色', 'bg': const Color(0xFFCCE8CF), 'text': const Color(0xFF2D4A2D)},
    {'name': '暗色', 'bg': const Color(0xFF1A1A2E), 'text': const Color(0xFFCCCCCC)},
    {'name': '黑色', 'bg': const Color(0xFF000000), 'text': const Color(0xFF999999)},
  ];

  // 亮度控制
  double _brightness = 0.8;

  // 动画控制器
  late AnimationController _controlsAnimController;
  late Animation<double> _controlsAnim;

  @override
  void initState() {
    super.initState();
    _splitPages();
    _pageController = PageController(initialPage: _currentPage);

    _controlsAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _controlsAnim = CurvedAnimation(
      parent: _controlsAnimController,
      curve: Curves.easeInOut,
    );

    // 设置沉浸式状态栏
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _controlsAnimController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _splitPages() {
    // 简单的分页逻辑：按字符数分页
    final content = widget.book.content;
    const charsPerPage = 500;
    _pages = [];
    for (var i = 0; i < content.length; i += charsPerPage) {
      final end = (i + charsPerPage > content.length)
          ? content.length
          : i + charsPerPage;
      _pages.add(content.substring(i, end));
    }
    if (_pages.isEmpty) {
      _pages.add('暂无内容');
    }
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
      if (_showControls) {
        _controlsAnimController.forward();
      } else {
        _controlsAnimController.reverse();
      }
    });
  }

  Color get _bgColor => _themes[_themeIndex]['bg'] as Color;
  Color get _textColor => _themes[_themeIndex]['text'] as Color;
  bool get _isDark => _themeIndex >= 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 背景和内容
          GestureDetector(
            onTap: _toggleControls,
            child: Container(
              color: _bgColor,
              child: SafeArea(
                child: Column(
                  children: [
                    // 顶部章节标题
                    _buildChapterHeader(),
                    // 主要内容区域
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: _pages.length,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                        },
                        itemBuilder: (context, index) {
                          return _buildPageContent(index);
                        },
                      ),
                    ),
                    // 底部页码
                    _buildPageIndicator(),
                  ],
                ),
              ),
            ),
          ),
          // 控制面板
          if (_showControls) ...[
            _buildTopControl(),
            _buildBottomControl(),
          ],
        ],
      ),
    );
  }

  Widget _buildChapterHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      alignment: Alignment.centerLeft,
      child: Text(
        widget.book.title,
        style: TextStyle(
          fontSize: 12,
          color: _textColor.withOpacity(0.4),
        ),
      ),
    );
  }

  Widget _buildPageContent(int index) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Text(
        _pages[index],
        style: TextStyle(
          fontSize: _fontSize,
          height: _lineHeight,
          color: _textColor,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    final progress = (_currentPage + 1) / _pages.length;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '${_currentPage + 1} / ${_pages.length}',
            style: TextStyle(
              fontSize: 11,
              color: _textColor.withOpacity(0.4),
            ),
          ),
          Text(
            '${(progress * 100).toInt()}%',
            style: TextStyle(
              fontSize: 11,
              color: _textColor.withOpacity(0.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopControl() {
    return AnimatedBuilder(
      animation: _controlsAnim,
      builder: (context, child) {
        return Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: FadeTransition(
            opacity: _controlsAnim,
            child: Container(
              color: _isDark ? const Color(0xFF2A2A2A) : Colors.white,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.arrow_back_ios_new,
                      color: _isDark ? Colors.white : AppTheme.textPrimary,
                      size: 20,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: Icon(
                      Icons.headphones,
                      color: _isDark ? Colors.white : AppTheme.textPrimary,
                      size: 22,
                    ),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.more_horiz,
                      color: _isDark ? Colors.white : AppTheme.textPrimary,
                      size: 22,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomControl() {
    return AnimatedBuilder(
      animation: _controlsAnim,
      builder: (context, child) {
        return Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: FadeTransition(
            opacity: _controlsAnim,
            child: Container(
              color: _isDark ? const Color(0xFF2A2A2A) : Colors.white,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).padding.bottom + 8,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 进度条
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Row(
                      children: [
                        Text(
                          '上一章',
                          style: TextStyle(
                            fontSize: 12,
                            color: _isDark
                                ? Colors.white60
                                : AppTheme.textSecondary,
                          ),
                        ),
                        Expanded(
                          child: SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              trackHeight: 2,
                              thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 6),
                              activeTrackColor: AppTheme.accentBlue,
                              inactiveTrackColor: _isDark
                                  ? Colors.white24
                                  : Colors.grey.shade300,
                              thumbColor: AppTheme.accentBlue,
                            ),
                            child: Slider(
                              value: _currentPage.toDouble(),
                              min: 0,
                              max: (_pages.length - 1).toDouble(),
                              onChanged: (value) {
                                setState(() {
                                  _currentPage = value.toInt();
                                  _pageController.jumpToPage(_currentPage);
                                });
                              },
                            ),
                          ),
                        ),
                        Text(
                          '下一章',
                          style: TextStyle(
                            fontSize: 12,
                            color: _isDark
                                ? Colors.white60
                                : AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 功能按钮
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildControlButton(Icons.list, '目录', () {
                          _showChapterList();
                        }),
                        _buildControlButton(Icons.brightness_6, '亮度', () {
                          _showBrightnessPanel();
                        }),
                        _buildControlButton(Icons.text_fields, '字号', () {
                          _showFontSettingsPanel();
                        }),
                        _buildControlButton(Icons.palette, '主题', () {
                          _showThemePanel();
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildControlButton(
      IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 24,
            color: _isDark ? Colors.white70 : AppTheme.textPrimary,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: _isDark ? Colors.white60 : AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  void _showChapterList() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      '目录',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _isDark ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '共${widget.book.chapters.length}章',
                      style: TextStyle(
                        fontSize: 13,
                        color: _isDark ? Colors.white60 : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.book.chapters.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(
                        widget.book.chapters[index],
                        style: TextStyle(
                          fontSize: 14,
                          color:
                          _isDark ? Colors.white70 : AppTheme.textPrimary,
                        ),
                      ),
                      trailing: index == 0
                          ? Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accentBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          '当前',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppTheme.accentBlue,
                          ),
                        ),
                      )
                          : null,
                      onTap: () => Navigator.pop(context),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showBrightnessPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '亮度调节',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDark ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Icon(
                          Icons.brightness_low,
                          color: _isDark
                              ? Colors.white60
                              : AppTheme.textSecondary,
                        ),
                        Expanded(
                          child: Slider(
                            value: _brightness,
                            onChanged: (value) {
                              setModalState(() => _brightness = value);
                            },
                            activeColor: AppTheme.accentBlue,
                          ),
                        ),
                        Icon(
                          Icons.brightness_high,
                          color: _isDark
                              ? Colors.white60
                              : AppTheme.textSecondary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showFontSettingsPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '阅读设置',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDark ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // 字号
                    Row(
                      children: [
                        Text(
                          '字号',
                          style: TextStyle(
                            fontSize: 14,
                            color: _isDark
                                ? Colors.white70
                                : AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        IconButton(
                          onPressed: () {
                            if (_fontSize > 14) {
                              setModalState(() => _fontSize -= 1);
                              setState(() {});
                              _splitPages();
                            }
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                          color: AppTheme.accentBlue,
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              '${_fontSize.toInt()}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: _isDark
                                    ? Colors.white
                                    : AppTheme.textPrimary,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            if (_fontSize < 28) {
                              setModalState(() => _fontSize += 1);
                              setState(() {});
                              _splitPages();
                            }
                          },
                          icon: const Icon(Icons.add_circle_outline),
                          color: AppTheme.accentBlue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // 行间距
                    Row(
                      children: [
                        Text(
                          '行距',
                          style: TextStyle(
                            fontSize: 14,
                            color: _isDark
                                ? Colors.white70
                                : AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Wrap(
                            spacing: 12,
                            children: [1.2, 1.5, 1.8, 2.0, 2.5].map((h) {
                              final isSelected = _lineHeight == h;
                              return GestureDetector(
                                onTap: () {
                                  setModalState(() => _lineHeight = h);
                                  setState(() {});
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppTheme.accentBlue
                                        : (_isDark
                                        ? Colors.white12
                                        : AppTheme.bgGrey),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    h.toString(),
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: isSelected
                                          ? Colors.white
                                          : (_isDark
                                          ? Colors.white60
                                          : AppTheme.textPrimary),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showThemePanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor: _isDark ? const Color(0xFF2A2A2A) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '阅读主题',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: _isDark ? Colors.white : AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(_themes.length, (index) {
                        final theme = _themes[index];
                        final isSelected = _themeIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setModalState(() => _themeIndex = index);
                            setState(() {});
                          },
                          child: Column(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: theme['bg'] as Color,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected
                                        ? AppTheme.accentBlue
                                        : Colors.grey.shade300,
                                    width: isSelected ? 3 : 1,
                                  ),
                                ),
                                child: isSelected
                                    ? const Icon(
                                  Icons.check,
                                  color: AppTheme.accentBlue,
                                  size: 20,
                                )
                                    : null,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                theme['name'] as String,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _isDark
                                      ? Colors.white60
                                      : AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}