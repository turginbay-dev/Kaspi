import 'package:flutter/material.dart';

const _kaspiRed = Color(0xFFE53935);
const _kaspiRedSoft = Color(0xFFFFE2DF);
const _pageBackground = Color(0xFFF3F4F7);
const _textPrimary = Color(0xFF181C25);
const _textSecondary = Color(0xFF667085);
const _cardBorder = Color(0xFFE6E8EE);

void main() {
  runApp(const KaspiGovApp());
}

class KaspiGovApp extends StatelessWidget {
  const KaspiGovApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kaspi Gosuslugi Mockup',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _pageBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _kaspiRed,
          brightness: Brightness.light,
        ).copyWith(
          primary: _kaspiRed,
          surface: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: _textPrimary,
            height: 1.05,
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: _textPrimary,
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
          bodyLarge: TextStyle(
            fontSize: 15,
            color: _textSecondary,
            height: 1.4,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: _textSecondary,
            height: 1.4,
          ),
          labelLarge: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
          labelMedium: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: _textSecondary,
          ),
        ),
      ),
      home: const KaspiGovHomePage(),
    );
  }
}

class KaspiGovHomePage extends StatefulWidget {
  const KaspiGovHomePage({super.key});

  @override
  State<KaspiGovHomePage> createState() => _KaspiGovHomePageState();
}

class _KaspiGovHomePageState extends State<KaspiGovHomePage> {
  static const _categories = [
    'Популярные',
    'Документы',
    'Транспорт',
    'Семья',
    'Бизнес',
  ];

  static const _overviewItems = [
    _OverviewItem(
      value: '12',
      label: 'документов',
      note: 'цифровой профиль',
      icon: Icons.badge_outlined,
    ),
    _OverviewItem(
      value: '03',
      label: 'активных',
      note: 'заявки и статусы',
      icon: Icons.file_copy_outlined,
    ),
    _OverviewItem(
      value: '2 450',
      label: 'тенге',
      note: 'платежи на сегодня',
      icon: Icons.payments_outlined,
    ),
  ];

  static const _services = [
    _GovService(
      title: 'Цифровые документы',
      subtitle: 'Удостоверение, паспорт и водительские права в одном месте.',
      badge: 'Топ',
      icon: Icons.account_box_outlined,
      accent: Color(0xFFFFE6E2),
      categories: ['Популярные', 'Документы'],
    ),
    _GovService(
      title: 'Адресная справка',
      subtitle: 'Скачать подтверждение регистрации без посещения ЦОН.',
      badge: 'PDF',
      icon: Icons.home_work_outlined,
      accent: Color(0xFFE7F1FF),
      categories: ['Популярные', 'Документы'],
    ),
    _GovService(
      title: 'Штрафы и налоги',
      subtitle: 'Проверить начисления и оплатить за пару касаний.',
      badge: '24/7',
      icon: Icons.receipt_long_outlined,
      accent: Color(0xFFFFF1D8),
      categories: ['Популярные', 'Транспорт'],
    ),
    _GovService(
      title: 'История авто',
      subtitle: 'Проверка регистрации, VIN и ограничений перед покупкой.',
      badge: 'VIN',
      icon: Icons.directions_car_outlined,
      accent: Color(0xFFE6F7F1),
      categories: ['Транспорт'],
    ),
    _GovService(
      title: 'Пособия на ребенка',
      subtitle: 'Статусы выплат, заявления и семейные льготы.',
      badge: 'Семья',
      icon: Icons.child_care_outlined,
      accent: Color(0xFFFFE9F5),
      categories: ['Популярные', 'Семья'],
    ),
    _GovService(
      title: 'Пенсионные выписки',
      subtitle: 'ЕНПФ, взносы и начисления по периодам в одном экране.',
      badge: 'ЕНПФ',
      icon: Icons.query_stats_outlined,
      accent: Color(0xFFE9EEFF),
      categories: ['Документы', 'Семья'],
    ),
    _GovService(
      title: 'Открытие ИП',
      subtitle: 'Быстрый старт для малого бизнеса и самозанятых.',
      badge: 'Бизнес',
      icon: Icons.business_center_outlined,
      accent: Color(0xFFEAF8E4),
      categories: ['Бизнес'],
    ),
    _GovService(
      title: 'Справка о несудимости',
      subtitle: 'Подать запрос и получить готовый документ онлайн.',
      badge: 'eGov',
      icon: Icons.verified_user_outlined,
      accent: Color(0xFFF0EBFF),
      categories: ['Популярные', 'Документы'],
    ),
  ];

  static const _reminders = [
    _Reminder(
      title: 'Налог на авто',
      subtitle: 'Оплатить до 25 апреля, чтобы не получить пеню.',
      action: 'Оплатить 18 420 ₸',
      icon: Icons.local_taxi_outlined,
      tint: Color(0xFFFFECE8),
    ),
    _Reminder(
      title: 'Срок действия ЭЦП',
      subtitle: 'Ключ истекает через 8 дней. Продлите заранее.',
      action: 'Продлить ЭЦП',
      icon: Icons.vpn_key_outlined,
      tint: Color(0xFFEAF3FF),
    ),
  ];

  static const _history = [
    _HistoryItem(
      title: 'Выписка по пенсионным взносам',
      status: 'Готово',
      time: '2 минуты назад',
      icon: Icons.download_done_rounded,
      color: Color(0xFF2EBD85),
    ),
    _HistoryItem(
      title: 'Перерегистрация автомобиля',
      status: 'На проверке',
      time: 'Сегодня, 14:20',
      icon: Icons.timelapse_rounded,
      color: Color(0xFFF5A524),
    ),
    _HistoryItem(
      title: 'Справка о зарегистрированных правах',
      status: 'Отправлено',
      time: 'Вчера, 18:45',
      icon: Icons.mark_email_read_outlined,
      color: Color(0xFF4A6CF7),
    ),
  ];

  static const _bottomItems = [
    _BottomItem(label: 'Главная', icon: Icons.home_rounded),
    _BottomItem(label: 'Платежи', icon: Icons.credit_card_rounded),
    _BottomItem(label: 'Маркет', icon: Icons.shopping_bag_outlined),
    _BottomItem(label: 'Госуслуги', icon: Icons.apartment_rounded),
    _BottomItem(label: 'Профиль', icon: Icons.person_outline_rounded),
  ];

  int _selectedCategoryIndex = 0;
  int _selectedBottomIndex = 3;

  List<_GovService> get _filteredServices {
    final selectedCategory = _categories[_selectedCategoryIndex];
    if (selectedCategory == 'Популярные') {
      return _services
          .where((service) => service.categories.contains('Популярные'))
          .toList();
    }

    return _services
        .where((service) => service.categories.contains(selectedCategory))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final showFrame = constraints.maxWidth >= 720;
        final phoneRadius = showFrame ? 34.0 : 0.0;
        final page = Container(
          color: Colors.white,
          child: Column(
            children: [
              Expanded(
                child: DecoratedBox(
                  decoration: const BoxDecoration(color: _pageBackground),
                  child: Stack(
                    children: [
                      const Positioned(
                        top: -90,
                        right: -70,
                        child: _GlowCircle(
                          size: 240,
                          color: Color(0x18E53935),
                        ),
                      ),
                      const Positioned(
                        top: 300,
                        left: -60,
                        child: _GlowCircle(
                          size: 200,
                          color: Color(0x10E53935),
                        ),
                      ),
                      const Positioned(
                        bottom: 100,
                        right: -50,
                        child: _GlowCircle(
                          size: 180,
                          color: Color(0x120F172A),
                        ),
                      ),
                      ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                        children: [
                          const _StatusBar(),
                          const SizedBox(height: 16),
                          _HeroCard(theme: theme),
                          const SizedBox(height: 16),
                          _SearchField(theme: theme),
                          const SizedBox(height: 18),
                          Row(
                            children: _overviewItems
                                .map(
                                  (item) => Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        right: item == _overviewItems.last ? 0 : 10,
                                      ),
                                      child: _OverviewCard(item: item),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            title: 'Категории',
                            trailing: '5 разделов',
                            theme: theme,
                          ),
                          const SizedBox(height: 12),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(
                                _categories.length,
                                (index) => Padding(
                                  padding: EdgeInsets.only(
                                    right: index == _categories.length - 1 ? 0 : 10,
                                  ),
                                  child: _CategoryChip(
                                    label: _categories[index],
                                    selected: _selectedCategoryIndex == index,
                                    onTap: () {
                                      setState(() {
                                        _selectedCategoryIndex = index;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          _SectionHeader(
                            title: 'Сервисы',
                            trailing: '${_filteredServices.length} доступно',
                            theme: theme,
                          ),
                          const SizedBox(height: 12),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 260),
                            child: GridView.builder(
                              key: ValueKey(_categories[_selectedCategoryIndex]),
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _filteredServices.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 12,
                                crossAxisSpacing: 12,
                                mainAxisExtent: 236,
                              ),
                              itemBuilder: (context, index) {
                                return _ServiceCard(service: _filteredServices[index]);
                              },
                            ),
                          ),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            title: 'Ближайшие действия',
                            trailing: '2 напоминания',
                            theme: theme,
                          ),
                          const SizedBox(height: 12),
                          ..._reminders.map(
                            (reminder) => Padding(
                              padding: EdgeInsets.only(
                                bottom: reminder == _reminders.last ? 0 : 12,
                              ),
                              child: _ReminderCard(reminder: reminder),
                            ),
                          ),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            title: 'История заявок',
                            trailing: 'Все статусы',
                            theme: theme,
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(color: _cardBorder),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x0D101828),
                                  blurRadius: 26,
                                  offset: Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Column(
                              children: List.generate(
                                _history.length,
                                (index) => _HistoryTile(
                                  item: _history[index],
                                  showDivider: index != _history.length - 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              _BottomBar(
                items: _bottomItems,
                selectedIndex: _selectedBottomIndex,
                onSelect: (index) {
                  setState(() {
                    _selectedBottomIndex = index;
                  });
                },
              ),
            ],
          ),
        );

        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(showFrame ? 24 : 0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: showFrame ? 430 : double.infinity,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(phoneRadius),
                      boxShadow: showFrame
                          ? const [
                              BoxShadow(
                                color: Color(0x1A0F172A),
                                blurRadius: 42,
                                offset: Offset(0, 24),
                              ),
                            ]
                          : const [],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(phoneRadius),
                      child: page,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Text(
          '9:41',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
        ),
        Spacer(),
        Icon(Icons.signal_cellular_alt_rounded, size: 18, color: _textPrimary),
        SizedBox(width: 4),
        Icon(Icons.wifi_rounded, size: 18, color: _textPrimary),
        SizedBox(width: 4),
        Icon(Icons.battery_full_rounded, size: 18, color: _textPrimary),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFF6359),
            Color(0xFFE53935),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26E53935),
            blurRadius: 34,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -12,
            right: -10,
            child: Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -34,
            right: 38,
            child: Container(
              height: 88,
              width: 88,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.apps_rounded, size: 16, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Kaspi.kz',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const _HeroIcon(icon: Icons.notifications_none_rounded),
                  const SizedBox(width: 10),
                  const _HeroAvatar(),
                ],
              ),
              const SizedBox(height: 26),
              Text(
                'Госуслуги',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontSize: 34,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Справки, документы и выплаты в одном разделе. Быстрая подача заявок и прозрачные статусы без визита в ЦОН.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Center(
                        child: Text(
                          'Открыть профиль',
                          style: TextStyle(
                            color: _textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '24/7',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'доступ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroIcon extends StatelessWidget {
  const _HeroIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}

class _HeroAvatar extends StatelessWidget {
  const _HeroAvatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      width: 42,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Center(
        child: Text(
          'BK',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _cardBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D101828),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: _textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Поиск справок, статусов и платежей',
              style: theme.textTheme.bodyLarge,
            ),
          ),
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: _kaspiRedSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.tune_rounded,
              color: _kaspiRed,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.item});

  final _OverviewItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: _kaspiRedSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: _kaspiRed, size: 20),
          ),
          const SizedBox(height: 14),
          Text(
            item.value,
            style: theme.textTheme.titleLarge?.copyWith(fontSize: 24),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: theme.textTheme.labelLarge?.copyWith(fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            item.note,
            style: theme.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.trailing,
    required this.theme,
  });

  final String title;
  final String trailing;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const Spacer(),
        Text(
          trailing,
          style: theme.textTheme.labelMedium?.copyWith(
            color: const Color(0xFF8B92A2),
          ),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? _kaspiRed : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? _kaspiRed : _cardBorder,
          ),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x1FE53935),
                    blurRadius: 18,
                    offset: Offset(0, 8),
                  ),
                ]
              : const [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : _textPrimary,
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final _GovService service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A101828),
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: service.accent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(service.icon, color: _textPrimary, size: 22),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7FA),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  service.badge,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: _textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            service.title,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            service.subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                'Подробнее',
                style: theme.textTheme.labelLarge?.copyWith(color: _kaspiRed),
              ),
              const Spacer(),
              const Icon(
                Icons.arrow_forward_rounded,
                color: _kaspiRed,
                size: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({required this.reminder});

  final _Reminder reminder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: reminder.tint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(reminder.icon, color: _textPrimary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.title,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  reminder.subtitle,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: reminder.tint,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    reminder.action,
                    style: theme.textTheme.labelLarge?.copyWith(fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({
    required this.item,
    required this.showDivider,
  });

  final _HistoryItem item;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(item.icon, color: item.color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.time,
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item.status,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: item.color,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: _textSecondary,
                  ),
                ],
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            color: _cardBorder,
            indent: 18,
            endIndent: 18,
          ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<_BottomItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _cardBorder)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          items.length,
          (index) => Expanded(
            child: GestureDetector(
              onTap: () => onSelect(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: selectedIndex == index
                      ? _kaspiRedSoft
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      items[index].icon,
                      size: 22,
                      color:
                          selectedIndex == index ? _kaspiRed : _textSecondary,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      items[index].label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: selectedIndex == index
                            ? _kaspiRed
                            : _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: size / 2,
            spreadRadius: size / 8,
          ),
        ],
      ),
    );
  }
}

class _OverviewItem {
  const _OverviewItem({
    required this.value,
    required this.label,
    required this.note,
    required this.icon,
  });

  final String value;
  final String label;
  final String note;
  final IconData icon;
}

class _GovService {
  const _GovService({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.icon,
    required this.accent,
    required this.categories,
  });

  final String title;
  final String subtitle;
  final String badge;
  final IconData icon;
  final Color accent;
  final List<String> categories;
}

class _Reminder {
  const _Reminder({
    required this.title,
    required this.subtitle,
    required this.action,
    required this.icon,
    required this.tint,
  });

  final String title;
  final String subtitle;
  final String action;
  final IconData icon;
  final Color tint;
}

class _HistoryItem {
  const _HistoryItem({
    required this.title,
    required this.status,
    required this.time,
    required this.icon,
    required this.color,
  });

  final String title;
  final String status;
  final String time;
  final IconData icon;
  final Color color;
}

class _BottomItem {
  const _BottomItem({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}
