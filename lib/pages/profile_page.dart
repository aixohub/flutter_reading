import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgGrey,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          SliverToBoxAdapter(child: _buildReadingStats()),
          SliverToBoxAdapter(child: _buildMenuSection()),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 20,
        left: 20,
        right: 20,
        bottom: 24,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () {},
              ),
            ],
          ),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF667EEA).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                '读',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            '读书爱好者',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '阅读让生活更美好',
            style: TextStyle(
              fontSize: 13,
              color: AppTheme.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatItem('12', '关注'),
              _buildDivider(),
              _buildStatItem('86', '粉丝'),
              _buildDivider(),
              _buildStatItem('128', '获赞'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 30,
      color: AppTheme.dividerColor,
    );
  }

  Widget _buildReadingStats() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '阅读数据',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildReadingStatItem(
                  Icons.access_time,
                  '126小时',
                  '总阅读时长',
                  const Color(0xFF667EEA),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildReadingStatItem(
                  Icons.menu_book,
                  '28本',
                  '读过的书',
                  const Color(0xFFFF6B6B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildReadingStatItem(
                  Icons.edit_note,
                  '56条',
                  '笔记数量',
                  const Color(0xFFFFB800),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildReadingStatItem(
                  Icons.calendar_today,
                  '365天',
                  '连续阅读',
                  const Color(0xFF2ED573),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // 阅读日历热力图模拟
          const Text(
            '本周阅读',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(7, (index) {
              final days = ['一', '二', '三', '四', '五', '六', '日'];
              final hours = [1.5, 2.0, 0.5, 3.0, 1.0, 2.5, 0.0];
              return _buildDayBar(days[index], hours[index]);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildReadingStatItem(
      IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDayBar(String day, double hours) {
    final maxHeight = 60.0;
    final barHeight = (hours / 3.0) * maxHeight;
    return Column(
      children: [
        Text(
          hours > 0 ? '${hours}h' : '',
          style: const TextStyle(fontSize: 10, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 4),
        Container(
          width: 28,
          height: maxHeight,
          decoration: BoxDecoration(
            color: AppTheme.bgGrey,
            borderRadius: BorderRadius.circular(4),
          ),
          alignment: Alignment.bottomCenter,
          child: Container(
            width: 28,
            height: barHeight,
            decoration: BoxDecoration(
              color: hours > 0
                  ? AppTheme.accentBlue.withOpacity(0.2 + (hours / 3.0) * 0.8)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          day,
          style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildMenuSection() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildMenuItem(Icons.bookmark_border, '我的书单', '3个书单'),
          _buildDividerLine(),
          _buildMenuItem(Icons.history, '阅读记录', '查看全部'),
          _buildDividerLine(),
          _buildMenuItem(Icons.note_outlined, '我的笔记', '56条笔记'),
          _buildDividerLine(),
          _buildMenuItem(Icons.download_outlined, '离线缓存', '已缓存6本'),
          _buildDividerLine(),
          _buildMenuItem(Icons.card_giftcard, '会员中心', '开通无限卡'),
          _buildDividerLine(),
          _buildMenuItem(Icons.people_outline, '邀请好友', '赢取阅读时长'),
          _buildDividerLine(),
          _buildMenuItem(Icons.help_outline, '帮助与反馈', ''),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String trailing) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.textPrimary, size: 22),
      title: Text(title, style: const TextStyle(fontSize: 15)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing.isNotEmpty)
            Text(
              trailing,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: AppTheme.textThird, size: 20),
        ],
      ),
      onTap: () {},
    );
  }

  Widget _buildDividerLine() {
    return const Divider(indent: 56, height: 0.5);
  }
}