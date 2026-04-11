import 'package:flutter/material.dart';

const _kaspiRed = Color(0xFFE31E24);
const _kaspiRedSoft = Color(0xFFFFE8E6);
const _background = Color(0xFFF3F4F6);
const _surface = Colors.white;
const _border = Color(0xFFE7E8EC);
const _textPrimary = Color(0xFF17181C);
const _textSecondary = Color(0xFF7E838D);
const _linkBlue = Color(0xFF2E5BFF);
const _identityPreviewAsset = 'assets/id_preview.png';
const _identityPdfName = 'foto_pdf.pdf';
const _egovKaspiSplashAsset = 'lib/Egov kaspi .png';
const _entrySplashDuration = Duration(seconds: 8);

void main() {
  runApp(const KaspiMockupApp());
}

class KaspiMockupApp extends StatelessWidget {
  const KaspiMockupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kaspi',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _background,
        colorScheme: ColorScheme.fromSeed(seedColor: _kaspiRed).copyWith(
          primary: _kaspiRed,
          surface: _surface,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
          titleLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
          titleMedium: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: _textPrimary,
          ),
          bodyLarge: TextStyle(
            fontSize: 14,
            height: 1.35,
            color: _textSecondary,
          ),
          bodyMedium: TextStyle(
            fontSize: 13,
            height: 1.35,
            color: _textSecondary,
          ),
          labelLarge: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: _textPrimary,
          ),
          labelMedium: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: _textSecondary,
          ),
        ),
      ),
      home: const KaspiHomeScreen(),
    );
  }
}

class KaspiHomeScreen extends StatelessWidget {
  const KaspiHomeScreen({super.key});

  static const _promoSlides = [
    _PromoSlide(
      title: 'Туры\nв Турцию',
      badge: '0-0-12',
      colors: [Color(0xFF08A0F7), Color(0xFF2A65F6)],
      accentColor: Color(0xFFFF6B3D),
      icon: Icons.flight_takeoff_rounded,
    ),
    _PromoSlide(
      title: 'Ноутбук облегчит\nработу',
      badge: '0-0-12',
      colors: [Color(0xFFB7D7FF), Color(0xFFF3B4EA)],
      accentColor: Color(0xFFFF6B3D),
      icon: Icons.laptop_mac_outlined,
    ),
    _PromoSlide(
      title: 'Платежи\nбез комиссии',
      badge: 'Kaspi',
      colors: [Color(0xFF9D5BFF), Color(0xFFFF6EA9)],
      accentColor: Color(0xFFFFFFFF),
      icon: Icons.payments_outlined,
    ),
  ];

  static const _shortcuts = [
    _HomeShortcut(
      title: 'Магазин',
      icon: Icons.shopping_cart_outlined,
    ),
    _HomeShortcut(
      title: 'Мой Банк',
      icon: Icons.smartphone_outlined,
    ),
    _HomeShortcut(
      title: 'Платежи',
      icon: Icons.account_balance_wallet_outlined,
    ),
    _HomeShortcut(
      title: 'Переводы',
      icon: Icons.compare_arrows_rounded,
    ),
    _HomeShortcut(
      title: 'Magnum',
      icon: Icons.local_mall_outlined,
      iconBackground: _kaspiRed,
      iconColor: Colors.white,
    ),
    _HomeShortcut(
      title: 'Travel',
      icon: Icons.luggage_outlined,
    ),
    _HomeShortcut(
      title: 'Госуслуги',
      icon: Icons.apartment_outlined,
      opensGovServices: true,
    ),
    _HomeShortcut(
      title: 'Объявления',
      icon: Icons.storefront_outlined,
    ),
  ];

  static const _financeTiles = [
    _FinanceTile(
      title: 'Рассрочка 0-0-12',
      subtitle: 'Покупки без переплаты',
      badge: '0-0-12',
      color: Color(0xFFFF6A2A),
    ),
    _FinanceTile(
      title: 'Кредит наличными',
      subtitle: 'до 2 млн тг',
      badge: 'K',
      color: Color(0xFF8CD320),
    ),
    _FinanceTile(
      title: 'Увеличить лимит',
      subtitle: 'до 500 000 тг',
      badge: 'Red+',
      color: Color(0xFFE33B2F),
    ),
    _FinanceTile(
      title: 'Накопить на депозит',
      subtitle: 'доход каждый месяц',
      badge: 'D',
      color: Color(0xFFFFC928),
    ),
  ];

  static const _deals = [
    _DealCard(
      title: 'Смартфон',
      badge: '0-0-12',
      bonus: '5% Б',
      color: Color(0xFFFFD6DE),
      icon: Icons.smartphone_rounded,
    ),
    _DealCard(
      title: 'Телевизор',
      badge: '0-0-12',
      bonus: '5% Б',
      color: Color(0xFFD9E5FF),
      icon: Icons.tv_rounded,
    ),
    _DealCard(
      title: 'Подарки',
      badge: '0-0-12',
      bonus: '5% Б',
      color: Color(0xFFFFE3D2),
      icon: Icons.redeem_rounded,
    ),
    _DealCard(
      title: 'Часы',
      badge: '0-0-12',
      bonus: '5% Б',
      color: Color(0xFFE4F0FF),
      icon: Icons.watch_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _HomeSearchRow(),
                            const SizedBox(height: 14),
                            SizedBox(
                              height: 122,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _promoSlides.length,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(width: 10),
                                itemBuilder: (context, index) => _PromoCard(
                                  slide: _promoSlides[index],
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: _shortcuts.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                mainAxisSpacing: 18,
                                crossAxisSpacing: 6,
                                mainAxisExtent: 74,
                              ),
                              itemBuilder: (context, index) {
                                final item = _shortcuts[index];
                                return _ShortcutTile(
                                  shortcut: item,
                                  onTap: () {
                                    if (item.opensGovServices) {
                                      Navigator.of(context).push(
                                        MaterialPageRoute<void>(
                                          builder: (_) =>
                                              const _EntrySplashScreen(
                                            destination: GosuslugiScreen(),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                );
                              },
                            ),
                            const SizedBox(height: 18),
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: _surface,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: _border),
                              ),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _financeTiles.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  mainAxisSpacing: 12,
                                  crossAxisSpacing: 12,
                                  mainAxisExtent: 72,
                                ),
                                itemBuilder: (context, index) {
                                  return _FinanceTileCard(
                                    tile: _financeTiles[index],
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 18),
                            const _MainBanner(),
                            const SizedBox(height: 18),
                            Text(
                              'Выгодно для вас',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 138,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: _deals.length,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(width: 10),
                                itemBuilder: (context, index) => _DealTile(
                                  deal: _deals[index],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const _BottomNavBar(selectedIndex: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class GosuslugiScreen extends StatefulWidget {
  const GosuslugiScreen({super.key});

  @override
  State<GosuslugiScreen> createState() => _GosuslugiScreenState();
}

class _GosuslugiScreenState extends State<GosuslugiScreen> {
  static const _documentCards = [
    _DocumentCardData(
      title: 'Удостоверение\nличности',
      color: Color(0xFFEAF7FF),
      icon: Icons.credit_card_outlined,
      opensIdentity: true,
    ),
    _DocumentCardData(
      title: 'Водительские\nправа',
      color: Color(0xFFFFEBE7),
      icon: Icons.badge_outlined,
    ),
    _DocumentCardData(
      title: 'Вид на\nжительство',
      color: Color(0xFFEAF7E9),
      icon: Icons.credit_card_outlined,
    ),
  ];

  static const _allServices = [
    _GovServiceItem(
      title: 'Справки',
      subtitle: 'Социальные, по недвижимости и медицинские',
      icon: Icons.description_outlined,
    ),
    _GovServiceItem(
      title: 'Прописка и снятие с прописки',
      subtitle: 'По месту жительства',
      icon: Icons.home_outlined,
    ),
    _GovServiceItem(
      title: 'Пособия и выплаты',
      subtitle: 'На ребенка, для многодетных, при потере работы',
      icon: Icons.payments_outlined,
    ),
    _GovServiceItem(
      title: 'Переоформление автомобиля',
      subtitle: 'Покупка и продажа авто онлайн',
      icon: Icons.directions_car_outlined,
    ),
    _GovServiceItem(
      title: 'Справки по форме 250',
      subtitle: 'Об активах и обязательствах',
      icon: Icons.receipt_long_outlined,
    ),
    _GovServiceItem(
      title: 'Замена водительских прав',
      subtitle: 'Продлить или заменить права',
      icon: Icons.drive_eta_outlined,
    ),
  ];

  static const _applications = [
    _GovApplicationItem(
      title: 'Справка по форме 250',
      status: 'Готово',
      date: 'Сегодня, 12:04',
      color: Color(0xFF2EBD85),
    ),
    _GovApplicationItem(
      title: 'Переоформление автомобиля',
      status: 'На проверке',
      date: 'Вчера, 18:40',
      color: Color(0xFFF6A623),
    ),
    _GovApplicationItem(
      title: 'Пособия и выплаты',
      status: 'Принято',
      date: '02.04.2026',
      color: Color(0xFF4F7AF7),
    ),
  ];

  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _GovHeader(
                              onBack: () => Navigator.of(context).pop(),
                            ),
                            const SizedBox(height: 18),
                            _GovTabs(
                              selectedIndex: _tabIndex,
                              onSelected: (index) {
                                setState(() {
                                  _tabIndex = index;
                                });
                              },
                            ),
                            const SizedBox(height: 16),
                            const _GovSearchBar(),
                            const SizedBox(height: 16),
                            if (_tabIndex == 0) ...[
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: _surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: _border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 132,
                                      child: ListView.separated(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: _documentCards.length,
                                        separatorBuilder: (context, index) =>
                                            const SizedBox(width: 12),
                                        itemBuilder: (context, index) {
                                          final item = _documentCards[index];
                                          return _DocumentPreviewCard(
                                            item: item,
                                            onTap: item.opensIdentity
                                                ? () {
                                                    Navigator.of(context).push(
                                                      MaterialPageRoute<void>(
                                                        builder: (_) =>
                                                            const _EntrySplashScreen(
                                                          destination:
                                                              IdentityDocumentScreen(),
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                : null,
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    const Row(
                                      children: [
                                        Text(
                                          'Все документы',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                            color: _linkBlue,
                                          ),
                                        ),
                                        Spacer(),
                                        Icon(
                                          Icons.chevron_right_rounded,
                                          color: _linkBlue,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                decoration: BoxDecoration(
                                  color: _surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: _border),
                                ),
                                child: Column(
                                  children: List.generate(
                                    _allServices.length,
                                    (index) => _GovServiceRow(
                                      item: _allServices[index],
                                      showDivider: index != _allServices.length - 1,
                                    ),
                                  ),
                                ),
                              ),
                            ] else ...[
                              Container(
                                decoration: BoxDecoration(
                                  color: _surface,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: _border),
                                ),
                                child: Column(
                                  children: List.generate(
                                    _applications.length,
                                    (index) => _ApplicationRow(
                                      item: _applications[index],
                                      showDivider:
                                          index != _applications.length - 1,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const _BottomNavBar(selectedIndex: 3),
            ],
          ),
        ),
      ),
    );
  }
}

class IdentityDocumentScreen extends StatefulWidget {
  const IdentityDocumentScreen({super.key});

  @override
  State<IdentityDocumentScreen> createState() => _IdentityDocumentScreenState();
}

class _IdentityDocumentScreenState extends State<IdentityDocumentScreen> {
  int _tabIndex = 0;

  static const _details = [
    _IdentityDetail(label: 'Фамилия', value: 'ТУРГИНБАЙ'),
    _IdentityDetail(label: 'Имя', value: 'БЕКЗАТ'),
    _IdentityDetail(label: 'Отчество', value: 'АСАНУЛЫ'),
    _IdentityDetail(label: 'Дата рождения', value: '26.11.2006'),
    _IdentityDetail(label: 'ЖСН / ИИН', value: '061126501268'),
    _IdentityDetail(label: 'Номер документа', value: '053938705'),
    _IdentityDetail(label: 'Регион', value: 'ТУРКИСТАН ОБЛЫСЫ'),
    _IdentityDetail(
      label: 'Кем выдан',
      value: 'КР ІШКІ ІСТЕР МИНИСТРЛІГІ',
    ),
    _IdentityDetail(label: 'Срок действия', value: '02.08.2023 - 01.08.2033'),
    _IdentityDetail(label: 'PDF файл', value: _identityPdfName),
  ];

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _GovHeader(
                              title: 'Удостоверение личности',
                              onBack: () => Navigator.of(context).pop(),
                            ),
                            const SizedBox(height: 18),
                            _IdentityTabs(
                              selectedIndex: _tabIndex,
                              onSelected: (index) {
                                setState(() {
                                  _tabIndex = index;
                                });
                              },
                            ),
                            const SizedBox(height: 20),
                            if (_tabIndex == 0)
                              const _IdentityDocumentCard()
                            else
                              _IdentityDetailsCard(details: _details),
                            const SizedBox(height: 24),
                            const _PrimaryActionButton(
                              label: 'Предъявить документ',
                              icon: Icons.qr_code_2_rounded,
                            ),
                            const SizedBox(height: 12),
                            const _SecondaryActionButton(
                              label: 'Отправить документ',
                              icon: Icons.ios_share_outlined,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EntrySplashScreen extends StatefulWidget {
  const _EntrySplashScreen({
    required this.destination,
  });

  final Widget destination;

  @override
  State<_EntrySplashScreen> createState() => _EntrySplashScreenState();
}

class _EntrySplashScreenState extends State<_EntrySplashScreen>
{
  @override
  void initState() {
    super.initState();
    Future<void>.delayed(_entrySplashDuration, () {
      if (!mounted) {
        return;
      }
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => widget.destination,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return _PhoneFrame(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 320,
                  height: 320,
                  child: Image.asset(
                    _egovKaspiSplashAsset,
                    fit: BoxFit.contain,
                    alignment: Alignment.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final framed = constraints.maxWidth >= 720;
        final radius = framed ? 30.0 : 0.0;

        return Center(
          child: Padding(
            padding: EdgeInsets.all(framed ? 24 : 0),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: framed ? 430 : double.infinity,
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius),
                  boxShadow: framed
                      ? const [
                          BoxShadow(
                            color: Color(0x19000000),
                            blurRadius: 32,
                            offset: Offset(0, 18),
                          ),
                        ]
                      : const [],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(radius),
                  child: child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HomeSearchRow extends StatelessWidget {
  const _HomeSearchRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: _surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _border),
            ),
            child: const Row(
              children: [
                Icon(Icons.search_rounded, size: 20, color: _textSecondary),
                SizedBox(width: 10),
                Text(
                  'Поиск по Kaspi.kz',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 44,
          width: 44,
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _border),
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.shopping_cart_outlined,
            color: _textSecondary,
          ),
        ),
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.slide});

  final _PromoSlide slide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 182,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: slide.colors),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -4,
            bottom: -4,
            child: Icon(
              slide.icon,
              size: 72,
              color: Colors.white.withValues(alpha: 0.34),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                slide.title,
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.05,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: slide.accentColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  slide.badge,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: slide.accentColor == Colors.white
                        ? _kaspiRed
                        : Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({
    required this.shortcut,
    required this.onTap,
  });

  final _HomeShortcut shortcut;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: shortcut.iconBackground ?? Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Icon(
              shortcut.icon,
              size: 26,
              color: shortcut.iconColor ?? _kaspiRed,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            shortcut.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              height: 1.1,
              fontWeight: FontWeight.w500,
              color: _textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FinanceTileCard extends StatelessWidget {
  const _FinanceTileCard({required this.tile});

  final _FinanceTile tile;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          decoration: BoxDecoration(
            color: tile.color,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            tile.badge,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tile.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                tile.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: _textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MainBanner extends StatelessWidget {
  const _MainBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF0C58D4), Color(0xFF59B9FF)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -6,
            bottom: -4,
            child: Icon(
              Icons.sports_esports_rounded,
              size: 96,
              color: Colors.white.withValues(alpha: 0.2),
            ),
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Геймплей\nбез границ',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  height: 1.05,
                  color: Colors.white,
                ),
              ),
              Spacer(),
              Row(
                children: [
                  _Dot(active: true),
                  SizedBox(width: 6),
                  _Dot(),
                  SizedBox(width: 6),
                  _Dot(),
                  SizedBox(width: 6),
                  _Dot(),
                  SizedBox(width: 6),
                  _Dot(),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({this.active = false});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 7,
      width: 7,
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.white.withValues(alpha: 0.45),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _DealTile extends StatelessWidget {
  const _DealTile({required this.deal});

  final _DealCard deal;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFF6A2A),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              deal.badge,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF8BD625),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              deal.bonus,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: deal.color,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Icon(deal.icon, size: 38, color: _textPrimary),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            deal.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _GovHeader extends StatelessWidget {
  const _GovHeader({
    required this.onBack,
    this.title = 'Госуслуги',
  });

  final VoidCallback onBack;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: GestureDetector(
            onTap: onBack,
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 18,
              color: _textPrimary,
            ),
          ),
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ],
    );
  }
}

class _GovTabs extends StatelessWidget {
  const _GovTabs({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _GovTabButton(
            label: 'Все услуги',
            selected: selectedIndex == 0,
            onTap: () => onSelected(0),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _GovTabButton(
            label: 'Мои заявки',
            selected: selectedIndex == 1,
            onTap: () => onSelected(1),
          ),
        ),
      ],
    );
  }
}

class _GovTabButton extends StatelessWidget {
  const _GovTabButton({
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
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? _textPrimary : _textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2.5,
            decoration: BoxDecoration(
              color: selected ? _kaspiRed : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}

class _IdentityTabs extends StatelessWidget {
  const _IdentityTabs({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F3F5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: _IdentityTabPill(
              label: 'Документ',
              selected: selectedIndex == 0,
              onTap: () => onSelected(0),
            ),
          ),
          Expanded(
            child: _IdentityTabPill(
              label: 'Реквизиты',
              selected: selectedIndex == 1,
              onTap: () => onSelected(1),
            ),
          ),
        ],
      ),
    );
  }
}

class _IdentityTabPill extends StatelessWidget {
  const _IdentityTabPill({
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
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? _surface : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: _textPrimary,
          ),
        ),
      ),
    );
  }
}

class _GovSearchBar extends StatelessWidget {
  const _GovSearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border),
      ),
      child: const Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: _textSecondary),
          SizedBox(width: 10),
          Text(
            'Поиск по госуслугам',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: _textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentPreviewCard extends StatelessWidget {
  const _DocumentPreviewCard({
    required this.item,
    this.onTap,
  });

  final _DocumentCardData item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 138,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9FB),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 44,
              width: 64,
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Icon(item.icon, color: _kaspiRed, size: 24),
            ),
            const Spacer(),
            Text(
              item.title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _textPrimary,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GovServiceRow extends StatelessWidget {
  const _GovServiceRow({
    required this.item,
    required this.showDivider,
  });

  final _GovServiceItem item;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              Container(
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  color: _kaspiRedSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Icon(item.icon, color: _kaspiRed, size: 21),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: Color(0xFFC6C9D0),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            indent: 14,
            endIndent: 14,
            color: _border,
          ),
      ],
    );
  }
}

class _ApplicationRow extends StatelessWidget {
  const _ApplicationRow({
    required this.item,
    required this.showDivider,
  });

  final _GovApplicationItem item;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  color: item.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.date,
                      style: const TextStyle(
                        fontSize: 12,
                        color: _textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                item.status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: item.color,
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            indent: 14,
            endIndent: 14,
            color: _border,
          ),
      ],
    );
  }
}

class _IdentityDocumentCard extends StatelessWidget {
  const _IdentityDocumentCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 512 / 665,
          child: InteractiveViewer(
            minScale: 1,
            maxScale: 1.35,
            boundaryMargin: const EdgeInsets.all(8),
            constrained: true,
            child: Transform.scale(
              scale: 1.02,
              child: Image.asset(
                _identityPreviewAsset,
                fit: BoxFit.contain,
                alignment: Alignment.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _IdentityDetailsCard extends StatelessWidget {
  const _IdentityDetailsCard({required this.details});

  final List<_IdentityDetail> details;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: List.generate(
          details.length,
          (index) => _IdentityDetailRow(
            detail: details[index],
            showDivider: index != details.length - 1,
          ),
        ),
      ),
    );
  }
}

class _IdentityDetailRow extends StatelessWidget {
  const _IdentityDetailRow({
    required this.detail,
    required this.showDivider,
  });

  final _IdentityDetail detail;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 108,
                child: Text(
                  detail.label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  detail.value,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            height: 1,
            indent: 14,
            endIndent: 14,
            color: _border,
          ),
      ],
    );
  }
}

class _PrimaryActionButton extends StatelessWidget {
  const _PrimaryActionButton({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF2F7DE1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 19, color: Colors.white),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _SecondaryActionButton extends StatelessWidget {
  const _SecondaryActionButton({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFC9D7EC)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 19, color: const Color(0xFF3B78D1)),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF3B78D1),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({required this.selectedIndex});

  final int selectedIndex;

  static const _items = [
    _BottomNavItem(label: 'Главная', icon: Icons.home_outlined),
    _BottomNavItem(label: 'Платежи', icon: Icons.grid_view_outlined),
    _BottomNavItem(label: 'Сообщения', icon: Icons.chat_bubble_outline_rounded),
    _BottomNavItem(label: 'Сервисы', icon: Icons.menu_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 16),
      decoration: const BoxDecoration(
        color: _surface,
        border: Border(top: BorderSide(color: _border)),
      ),
      child: Row(
        children: List.generate(
          _items.length,
          (index) => Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      _items[index].icon,
                      size: 23,
                      color: selectedIndex == index ? _kaspiRed : _textSecondary,
                    ),
                    if (index == 2)
                      Positioned(
                        top: -4,
                        right: -6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: _kaspiRed,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            '6',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  _items[index].label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: selectedIndex == index ? _kaspiRed : _textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PromoSlide {
  const _PromoSlide({
    required this.title,
    required this.badge,
    required this.colors,
    required this.accentColor,
    required this.icon,
  });

  final String title;
  final String badge;
  final List<Color> colors;
  final Color accentColor;
  final IconData icon;
}

class _HomeShortcut {
  const _HomeShortcut({
    required this.title,
    required this.icon,
    this.iconBackground,
    this.iconColor,
    this.opensGovServices = false,
  });

  final String title;
  final IconData icon;
  final Color? iconBackground;
  final Color? iconColor;
  final bool opensGovServices;
}

class _FinanceTile {
  const _FinanceTile({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String badge;
  final Color color;
}

class _DealCard {
  const _DealCard({
    required this.title,
    required this.badge,
    required this.bonus,
    required this.color,
    required this.icon,
  });

  final String title;
  final String badge;
  final String bonus;
  final Color color;
  final IconData icon;
}

class _DocumentCardData {
  const _DocumentCardData({
    required this.title,
    required this.color,
    required this.icon,
    this.opensIdentity = false,
  });

  final String title;
  final Color color;
  final IconData icon;
  final bool opensIdentity;
}

class _GovServiceItem {
  const _GovServiceItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

class _GovApplicationItem {
  const _GovApplicationItem({
    required this.title,
    required this.status,
    required this.date,
    required this.color,
  });

  final String title;
  final String status;
  final String date;
  final Color color;
}

class _IdentityDetail {
  const _IdentityDetail({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

class _BottomNavItem {
  const _BottomNavItem({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}
