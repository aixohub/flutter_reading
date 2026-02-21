import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class IdeasPage extends StatelessWidget {
  const IdeasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgGrey,
      appBar: AppBar(
        title: const Text('想法'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _sampleIdeas.length,
        itemBuilder: (context, index) {
          final idea = _sampleIdeas[index];
          return _buildIdeaCard(idea);
        },
      ),
    );
  }

  Widget _buildIdeaCard(Map<String, String> idea) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppTheme.accentBlue.withOpacity(0.1),
                child: Text(
                  idea['user']![0],
                  style: const TextStyle(
                    color: AppTheme.accentBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    idea['user']!,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    idea['time']!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz, color: AppTheme.textSecondary),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            idea['content']!,
            style: const TextStyle(fontSize: 14, height: 1.6),
          ),
          if (idea['quote'] != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppTheme.bgGrey,
                borderRadius: BorderRadius.circular(6),
                border: const Border(
                  left: BorderSide(color: AppTheme.accentBlue, width: 3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.format_quote, size: 16, color: AppTheme.textSecondary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      idea['quote']!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              _buildActionButton(Icons.thumb_up_outlined, idea['likes']!),
              const SizedBox(width: 24),
              _buildActionButton(Icons.chat_bubble_outline, idea['comments']!),
              const SizedBox(width: 24),
              _buildActionButton(Icons.share_outlined, '分享'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.textSecondary),
        const SizedBox(width: 4),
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

  List<Map<String, String>> get _sampleIdeas => [
    {
      'user': '张三',
      'time': '2小时前',
      'content': '读完《活着》，深受触动。余华用最朴实的语言，讲述了最深刻的人生道理。活着本身就是最大的意义。',
      'quote': '人是为活着本身而活着的，而不是为了活着之外的任何事物所活着。——《活着》',
      'likes': '128',
      'comments': '32',
    },
    {
      'user': '李四',
      'time': '5小时前',
      'content':
      '三体中对宇宙文明的描写太震撼了，黑暗森林法则让人不寒而栗。刘慈欣的想象力真的是无与伦比。强烈推荐给每一个科幻爱好者！',
      'quote': '宇宙就是一座黑暗森林，每个文明都是带枪的猎人。——《三体》',
      'likes': '256',
      'comments': '48',
    },
    {
      'user': '王五',
      'time': '1天前',
      'content': '百年孤独的魔幻现实主义手法实在高明。马尔克斯把一个家族的兴衰史写得如此荡气回肠，每一个角色都令人难忘。',
      'likes': '89',
      'comments': '15',
    },
    {
      'user': '赵六',
      'time': '2天前',
      'content': '今天开始读《小王子》，虽然是一本"童话"，但其中蕴含的哲理让成年人更能感同身受。每个大人都曾经是小孩子。',
      'quote': '所有的大人都曾经是小孩，虽然，只有少数的人记得。——《小王子》',
      'likes': '67',
      'comments': '21',
    },
  ];
}