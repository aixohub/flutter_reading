import 'package:flutter/material.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String description;
  final double rating;
  final int ratingCount;
  final String category;
  final double readProgress; // 0.0 - 1.0
  final List<String> chapters;
  final String content; // 模拟内容

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    this.description = '',
    this.rating = 0.0,
    this.ratingCount = 0,
    this.category = '',
    this.readProgress = 0.0,
    this.chapters = const [],
    this.content = '',
  });

  Book copyWith({double? readProgress}) {
    return Book(
      id: id,
      title: title,
      author: author,
      coverUrl: coverUrl,
      description: description,
      rating: rating,
      ratingCount: ratingCount,
      category: category,
      readProgress: readProgress ?? this.readProgress,
      chapters: chapters,
      content: content,
    );
  }
}

// 模拟数据
class BookData {
  static const String _sampleContent = '''
      第一章 初入江湖

  天色微明，晨雾笼罩着整个山谷。远处的山峦在薄雾中若隐若现，宛如一幅水墨画卷。

  少年背着一个简单的包袱，沿着蜿蜒的山路缓缓前行。他的眼中充满了对未知世界的期待和好奇。这一天，他终于要离开生活了十六年的小山村，踏上前往繁华都市的旅途。

  "阿远，路上小心些。"身后传来母亲略带沙哑的声音。

  少年回头，看见母亲站在村口的老槐树下，晨风吹动她花白的发丝。他用力地点了点头，大声说道："娘，您放心，我会照顾好自己的！"

  这个少年名叫林远，今年刚满十六岁。他从小在山村长大，跟着村里的老先生读了几年书，学了些粗浅的功夫。虽然算不上什么高手，但在同龄人中已经算是出类拔萃。

  山路崎岖，但林远的脚步轻快而稳健。多年的山间生活让他的体魄远超常人，即便负重前行也毫不费力。

  走了大约两个时辰，林远终于来到了山脚下的小镇。这是他第一次来到如此热闹的地方——虽然这只是一个不大的集镇，但对于从未走出过山村的他来说，已经足够让人眼花缭乱了。

  街道两旁店铺林立，叫卖声此起彼伏。有卖包子馒头的早点铺子，有出售各色布匹的绸缎庄，还有一家看起来颇为气派的酒楼，门前挂着一面写有"醉仙楼"三个大字的旗幡。

  林远的肚子适时地叫了起来。他摸了摸怀里母亲给他准备的几两碎银，犹豫了一下，还是走进了路边一家看起来比较朴素的面摊。

  "老板，来一碗阳春面。"

  "好嘞！客官稍等！"

  面摊的老板是个中年汉子，手脚麻利，不一会儿就端上了一碗热气腾腾的面条。面汤清澈，上面漂着几片翠绿的葱花，香气扑鼻。

  林远吃得很快，这碗面虽然简单，但比起山村里的粗茶淡饭，已经算是难得的美味了。

  就在他准备付账离开的时候，面摊外面突然传来一阵骚动。只见几个身穿黑衣的壮汉正拦住一个老人，为首的那人满脸横肉，语气蛮横："老头，识相的就把东西交出来，否则别怪我们不客气！"

  那老人虽然头发花白，但精神矍铄，背脊挺得笔直。他冷冷地看着面前的几个黑衣人，丝毫不惧："东西是我师父传给我的，你们休想夺走！"

  林远看着这一幕，心中涌起一股义愤。他从小就被老先生教导要行侠仗义，见到不平之事不能袖手旁观。

  但理智告诉他，对方人多势众，而且看起来身手不凡。以他目前的实力，贸然出手恐怕只会添乱。

  就在他犹豫不决的时候，一个清脆的声音在人群中响起："光天化日之下，你们竟敢欺负一个老人家，还有没有王法？"

  林远循声望去，只见一个身穿淡蓝色长裙的少女从人群中走出。她看起来也就十五六岁的年纪，面容清秀，眼神明亮，一头青丝用一根简单的发带束着，英气中透着几分灵动。

  为首的黑衣人看了少女一眼，不屑地笑道："哪来的小丫头，多管闲事？赶紧滚开，否则连你一起收拾！"

  少女丝毫不惧，她轻轻一跃，身形如燕般轻盈，竟然直接越过了几个黑衣人，稳稳地落在了老人身前。

  "好身手！"林远忍不住在心中赞叹。

  接下来发生的事情让林远更加震惊。少女出手如风，三招两式就把几个黑衣人打得落花流水。她的功夫和林远学的完全不同，招式精妙，力道恰到好处，每一击都打在对手的要害之处。

  不到一盏茶的功夫，几个黑衣人就抱头鼠窜，消失在街道的尽头。

  周围的百姓纷纷叫好鼓掌。少女微微一笑，转身对老人说："老人家，您没事吧？"

  老人感激地点了点头："多谢姑娘出手相救。不知姑娘如何称呼？"

  "我叫苏晴，路过此地，举手之劳，不足挂齿。"少女说着，向老人行了一礼。

  林远看着这一切，心中既佩服又有些惭愧。他暗暗下定决心，一定要好好修炼，将来也能像这位少女一样，有实力保护弱者，匡扶正义。

  他付了面钱，背起包袱，继续踏上了旅途。前方的路还很长，但他的心中已经燃起了一团火焰。
  
  第二章 初遇高人
  
  离开小镇后，林远沿着官道继续向北行进。按照老先生的指点，他要去的地方是位于千里之外的云台城，那里有一座闻名天下的书院——云台书院。

  据说云台书院不仅教授经史子集，更传授各种奇门功法。每年都有无数年轻人从四面八方赶来，希望能通过入学考核，成为书院的学生。

  走了大半天的路，林远来到了一片茂密的树林前。官道从树林中穿过，两旁古木参天，枝叶繁茂，将天空遮得严严实实。

  林间光线昏暗，空气中弥漫着泥土和落叶的气息。不时有几声鸟鸣从深处传来，更增添了几分幽寂。

  林远加快了脚步。他知道这种偏僻的地方往往是强盗出没之处，虽然他不怕，但能避免麻烦还是尽量避免的好。

  然而，他的担心还是成了现实。走到树林深处时，前方的路突然被几棵倒下的大树挡住了。林远正要绕路而行，身后突然传来一阵脚步声。

  他回头一看，只见七八个蒙面人手持刀棍，从树林两侧包围了过来。

  "此路是我开，此树是我栽。要想从此过，留下买路财！"为首的蒙面人大声喝道。

  林远暗暗叹了口气。他放下包袱，拱手说道："各位好汉，在下只是一个赶路的穷书生，身上并没有什么值钱的东西。还请各位行个方便。"

  "少废话！"为首的蒙面人挥了挥手中的大刀，"把包袱留下，人可以走！"

  林远知道包袱里有母亲给他的盘缠和干粮，如果被抢走，接下来的路就难走了。他深吸一口气，摆出了老先生教他的防御姿势。

  "看来这小子是要硬来了。兄弟们，给我上！"

  几个蒙面人一拥而上。林远虽然功夫不算高强，但应对这些普通的山贼还是绰绰有余的。他左闪右避，时不时还击几拳，一时间竟然和这群人打了个旗鼓相当。

  但毕竟寡不敌众，时间一长，林远渐渐体力不支。就在他即将被一个蒙面人的棍子击中后背时，一道白影从天而降，轻飘飘地落在了他的身前。

  只见一个白衣老者负手而立，长须飘飘，仙风道骨。他只是随意地挥了挥衣袖，一股无形的力量就将周围的蒙面人全部震退了数步。

  "滚。"老者只说了一个字，语气平淡，但其中蕴含的威压让几个蒙面人吓得面无人色，丢下武器，转身就跑。

  林远惊呆了。他从未见过如此高深的功力，仅仅一挥袖就能将人震退，这简直就是传说中的绝世高手。

  "前辈，多谢救命之恩！"林远连忙跪下行礼。

  白衣老者看了他一眼，目光中带着几分审视和好奇："小家伙，你的根骨倒是不错。你这功夫是跟谁学的？"

  "回前辈，是村里的张老先生教的。"

  "张道元？"白衣老者眼中闪过一丝惊讶，"原来是他的弟子。他还好吗？"

  林远一愣，没想到这位高人竟然认识张老先生。"张先生他……三年前已经过世了。"

  白衣老者沉默了片刻，然后长叹一声："道元兄，没想到你竟然先走一步了。"

  他转过身，看着林远："你叫什么名字？要去哪里？"

  "晚辈林远，要去云台城的云台书院求学。"

  "云台书院……"老者点了点头，"既然你是道元兄的弟子，那我就送你一程吧。正好我也要去云台城办点事。"

  就这样，林远有了一位意想不到的同行者。在接下来的旅途中，他将会发现，这位白衣老者的身份远比他想象的要神秘得多。而这次偶遇，也将彻底改变他的人生。''';

  static List<Book> get shelfBooks => [
    Book(
      id: '1',
      title: '活着',
      author: '余华',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s29053580.jpg',
      description:
      '《活着》是作家余华的代表作之一，讲述了在大时代背景下，随着内战、三反五反、大跃进、文化大革命等社会变革，徐福贵的人生和家庭不断经受着苦难，到了最后所有亲人都先后离他而去，仅剩下年老的他和一头老牛相依为命。',
      rating: 9.4,
      ratingCount: 285634,
      category: '文学',
      readProgress: 0.35,
      chapters: ['第一章', '第二章', '第三章', '第四章', '第五章', '第六章', '第七章', '第八章'],
      content: _sampleContent,
    ),
    Book(
      id: '2',
      title: '三体',
      author: '刘慈欣',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s2768378.jpg',
      description: '文化大革命如火如荼进行的同时，军方探寻外星文明的绝秘计划"红岸工程"取得了突破性进展。',
      rating: 8.9,
      ratingCount: 456789,
      category: '科幻',
      readProgress: 0.68,
      chapters: ['第一章 疯狂年代', '第二章 寂静的春天', '第三章 红岸之二', '第四章 红岸往事'],
      content: _sampleContent,
    ),
    Book(
      id: '3',
      title: '百年孤独',
      author: '加西亚·马尔克斯',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s6384944.jpg',
      description: '《百年孤独》是魔幻现实主义文学的代表作，描写了布恩迪亚家族七代人的传奇故事。',
      rating: 9.3,
      ratingCount: 198765,
      category: '外国文学',
      readProgress: 0.12,
      chapters: ['第一章', '第二章', '第三章', '第四章'],
      content: _sampleContent,
    ),
    Book(
      id: '4',
      title: '小王子',
      author: '安托万·德·圣-埃克苏佩里',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s1103152.jpg',
      description: '小王子是一个超凡脱俗的仙童，住在一颗只比他大一丁点儿的小行星上。',
      rating: 9.0,
      ratingCount: 345678,
      category: '童话',
      readProgress: 0.0,
      chapters: ['第一章', '第二章', '第三章'],
      content: _sampleContent,
    ),
    Book(
      id: '5',
      title: '围城',
      author: '钱钟书',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s1070222.jpg',
      description: '《围城》是钱钟书所著的长篇小说。围在城里的人想逃出来，城外的人想冲进去。',
      rating: 8.9,
      ratingCount: 234567,
      category: '文学',
      readProgress: 0.52,
      chapters: ['第一章', '第二章', '第三章', '第四章', '第五章'],
      content: _sampleContent,
    ),
    Book(
      id: '6',
      title: '人类简史',
      author: '尤瓦尔·赫拉利',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s27814883.jpg',
      description: '十万年前，地球上至少有六种不同的人，为何今天却只剩下了我们自己？',
      rating: 9.1,
      ratingCount: 167890,
      category: '社科',
      readProgress: 0.0,
      chapters: ['第一章 认知革命', '第二章 农业革命', '第三章 人类的融合统一'],
      content: _sampleContent,
    ),
  ];

  static List<Book> get recommendBooks => [
    Book(
      id: '7',
      title: '明朝那些事儿',
      author: '当年明月',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s2078551.jpg',
      description: '从朱元璋的出身开始写起，到崇祯皇帝自缢明朝灭亡为止。',
      rating: 9.2,
      ratingCount: 398765,
      category: '历史',
      content: _sampleContent,
    ),
    Book(
      id: '8',
      title: '月亮与六便士',
      author: '毛姆',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s2659208.jpg',
      description: '一个英国证券交易所的经纪人，本已有牢靠的职业和地位、美满的家庭，但却迷恋上绘画。',
      rating: 9.0,
      ratingCount: 256789,
      category: '外国文学',
      content: _sampleContent,
    ),
    Book(
      id: '9',
      title: '杀死一只知更鸟',
      author: '哈珀·李',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s28043erta.jpg',
      description: '成长总是个让人烦恼的命题。成长有时候会很缓慢，如小溪般一点一点涌来。',
      rating: 9.2,
      ratingCount: 145678,
      category: '外国文学',
      content: _sampleContent,
    ),
    Book(
      id: '10',
      title: '红楼梦',
      author: '曹雪芹',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s1070959.jpg',
      description: '《红楼梦》是一部百科全书式的长篇小说。以宝黛爱情悲剧为主线。',
      rating: 9.6,
      ratingCount: 412345,
      category: '古典文学',
      content: _sampleContent,
    ),
    Book(
      id: '11',
      title: '解忧杂货店',
      author: '东野圭吾',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s27264181.jpg',
      description: '僻静的街道旁有一家杂货店，只要写下烦恼投进卷帘门的投信口，第二天就会在店后的牛奶箱里得到回答。',
      rating: 8.5,
      ratingCount: 345678,
      category: '推理',
      content: _sampleContent,
    ),
    Book(
      id: '12',
      title: '平凡的世界',
      author: '路遥',
      coverUrl: 'https://img2.doubanio.com/view/subject/l/public/s1144911.jpg',
      description: '《平凡的世界》是中国作家路遥创作的一部百万字的小说。',
      rating: 9.0,
      ratingCount: 289012,
      category: '文学',
      content: _sampleContent,
    ),
  ];

  static List<String> get categories => [
    '全部',
    '文学',
    '科幻',
    '历史',
    '社科',
    '推理',
    '哲学',
    '心理',
    '经管',
    '童话',
    '古典文学',
    '外国文学',
  ];

  static List<Map<String, dynamic>> get rankingData => [
    {
      'title': '飙升榜',
      'icon': Icons.trending_up,
      'color': const Color(0xFFFF6B6B),
      'books': recommendBooks.take(3).toList(),
    },
    {
      'title': '热搜榜',
      'icon': Icons.local_fire_department,
      'color': const Color(0xFFFF9F43),
      'books': shelfBooks.take(3).toList(),
    },
    {
      'title': '新书榜',
      'icon': Icons.auto_awesome,
      'color': const Color(0xFF54A0FF),
      'books': recommendBooks.reversed.take(3).toList(),
    },
  ];
}