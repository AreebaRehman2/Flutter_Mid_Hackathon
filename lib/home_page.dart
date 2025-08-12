import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:quickcash/menu_page.dart';

/// ===== THEME / CONSTANTS =====
const kPurple = Color(0xFF6C2DC7);
const kPurpleDark = Color(0xFF5D20BE);
const kSoftLavender = Color(0xFFF6F2FF);
const kMint = Color(0xFF0FAF9A);
const kSheetRadius = Radius.circular(28);
const kBottomBarHeight = 84.0;
const kFabDiameter = 64.0;
const kSidePadding = 20.0;

class QuickCashApp extends StatelessWidget {
  const QuickCashApp({super.key});
  @override
  Widget build(BuildContext context) {
    final base = ThemeData(useMaterial3: true);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuickCash',
      theme: base.copyWith(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: base.colorScheme.copyWith(primary: kPurple),
        textTheme: base.textTheme.copyWith(
          displayMedium: const TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.w900,
          ),
          titleLarge: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.black
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
          bodyMedium: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const RootShell(),
    );
  }
}

/// ===== ROOT + NAV =====
class RootShell extends StatefulWidget {
  const RootShell({super.key});
  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const PlaceholderScreen('Report'),
      const PlaceholderScreen('History'),
      const PlaceholderScreen('Profile'),
    ];

    return Scaffold(
      extendBody: true,
      body: pages[tab],
      floatingActionButton: SizedBox(
        width: kFabDiameter,
        height: kFabDiameter,
        child: FloatingActionButton(
          elevation: 12,
          shape: const CircleBorder(),
          backgroundColor: kPurple,
          onPressed: () {
Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=> MenuPage()));

          },
          child: const Icon(Icons.qr_code_2, size: 36, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        height: kBottomBarHeight,
        notchMargin: 8,
        color: const Color(0xFFF5EEF9),
        shape: const AutomaticNotchedShape(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          StadiumBorder(),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _Bar(
                'Home',
                Icons.swap_horiz_rounded,
                tab == 0,
                () => setState(() => tab = 0),
              ),
              _Bar(
                'Report',
                Icons.receipt_long_outlined,
                tab == 1,
                () => setState(() => tab = 1),
              ),
              const SizedBox(width: kFabDiameter),
              _Bar(
                'History',
                Icons.description_outlined,
                tab == 2,
                () => setState(() => tab = 2),
              ),
              _Bar(
                'Profile',
                Icons.person_outline,
                tab == 3,
                () => setState(() => tab = 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  const _Bar(this.label, this.icon, this.selected, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) {
    final color = selected ? kPurple : Colors.black87;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ===== UTIL =====
double _bottomSpacer(BuildContext context) {
  final safe = MediaQuery.of(context).viewPadding.bottom;
  return kBottomBarHeight + (kFabDiameter * .9) + 28 + safe;
}

/// ===== HEADER (premium) =====
class HeroHeader extends StatelessWidget {
  final bool withBottomCurve;
  final double height;
  const HeroHeader({super.key, this.withBottomCurve = true, this.height = 310});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Stack(
        children: [
          // gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [kPurple, kPurpleDark],
                begin: Alignment(-0.8, -1),
                end: Alignment(1, 1),
              ),
            ),
          ),
          // rings
          Positioned(top: -50, right: -80, child: _ring(280, .10)),
          Positioned(top: 90, left: -70, child: _ring(220, .07)),
          // subtle glare
          Positioned.fill(
            child: IgnorePointer(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 0.0, sigmaY: 0.0),
                child: Container(color: Colors.white.withOpacity(0.02)),
              ),
            ),
          ),
          if (withBottomCurve)
            Positioned(
              bottom: -1,
              left: 0,
              right: 0,
              child: Container(
                height: 50,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
                ),
              ),
            ),
          // content
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                kSidePadding,
                12,
                kSidePadding,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.white24,
                            child: Icon(
                              Icons.monetization_on,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'QuickCash',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                      _pointsPill(),
                    ],
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Your Balance',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text(
                        'Rp 24.321.900',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 8),
                      Padding(
                        padding: EdgeInsets.only(bottom: 6),
                        child: Icon(
                          Icons.visibility_off_outlined,
                          color: Colors.white70,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ring(double size, double opacity) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white.withOpacity(opacity), width: 26),
    ),
  );
}

Widget _pointsPill() => Container(
  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(26),
    boxShadow: const [
      BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
    ],
  ),
  child: Row(
    children: const [
      Icon(
        Icons.workspace_premium_outlined,
        color: Color(0xFFF5A623),
        size: 18,
      ),
      SizedBox(width: 6),
      Text(
        '1.972 Points',
        style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w800),
      ),
    ],
  ),
);

/// ===== HOME (improved) =====
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openServicesSheet(BuildContext context) {
    // modal sheet with draggable body
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (_) => const _ServicesSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: HeroHeader()),
          // Floating action card
          SliverToBoxAdapter(
            child: Transform.translate(
              offset: const Offset(0, -88),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _ActionCard(onMore: () => _openServicesSheet(context)),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 6)),
          const SliverToBoxAdapter(child: _HeaderRow('Send Again')),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 124,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  _AddNewChip(),
                  _AvatarTile('https://i.pravatar.cc/150?img=65', 'Alexandria'),
                  _AvatarTile('https://i.pravatar.cc/150?img=12', 'Immanuel'),
                  _AvatarTile('https://i.pravatar.cc/150?img=48', 'Kayshania'),
                  _AvatarTile('https://i.pravatar.cc/150?img=3', 'Ibrahim'),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 18)),
          const SliverToBoxAdapter(child: _HeaderRow('Lastest Transaction')),
          const SliverToBoxAdapter(child: SizedBox(height: 4)),
          const SliverToBoxAdapter(
            child: _TxRow(
              Icons.sync_alt_rounded,
              'Transfer',
              'Yesterday · 19:12',
              '-Rp 600.000',
              true,
            ),
          ),
          const SliverToBoxAdapter(
            child: _TxRow(
              Icons.account_balance_wallet_outlined,
              'Top Up',
              'May 29, 2023 · 19:12',
              '+Rp 260.000',
              false,
            ),
          ),
          const SliverToBoxAdapter(
            child: _TxRow(
              Icons.wifi_rounded,
              'Internet',
              'May 16, 2023 · 17:34',
              '-Rp 350.000',
              true,
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: _bottomSpacer(context))),
        ],
      ),
    );
  }
}

/// Floating action card with ripple + press animation
class _ActionCard extends StatefulWidget {
  final VoidCallback onMore;
  const _ActionCard({required this.onMore});
  @override
  State<_ActionCard> createState() => _ActionCardState();
}

class _ActionCardState extends State<_ActionCard> {
  int _pressed = -1;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 12,
    
      shadowColor: Colors.black.withOpacity(.14),
      borderRadius: BorderRadius.circular(26),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 95, horizontal: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _pressable(
              0,
              const _Action(
                icon: Icons.sync_alt_rounded, label: 'Transfer'),
              () {},
            ),
            _pressable(
              1,
              const _Action(
                icon: Icons.account_balance_wallet_outlined,
                label: 'Top Up',
              ),
              () {},
            ),
            _pressable(
              2,
              const _Action(icon: Icons.download_rounded, label: 'Withdraw'),
              () {},
            ),
            _pressable(
              3,
              const _Action(icon: Icons.more_horiz, label: 'More'),
              widget.onMore,
            ),
          ],
        ),
      ),
    );
  }

  Widget _pressable(int idx, Widget child, VoidCallback onTap) {
    final pressed = _pressed == idx;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = idx),
      onTapCancel: () => setState(() => _pressed = -1),
      onTapUp: (_) => setState(() => _pressed = -1),
      onTap: onTap,
      child: AnimatedScale(
        scale: pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: child,
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Action({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return InkResponse(
      radius: 42,
      highlightShape: BoxShape.circle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: kSoftLavender,
            child: Icon(icon, color: kPurple, size: 30),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16,color: Colors.black),
          ),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  final String title;
  const _HeaderRow(this.title, {super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kSidePadding),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          Row(
            children: const [
              Text(
                'See all',
                style: TextStyle(color: kMint, fontWeight: FontWeight.w800),
              ),
              SizedBox(width: 6),
              Icon(Icons.arrow_right_alt, color: kMint),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddNewChip extends StatelessWidget {
  const _AddNewChip({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: Column(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(60),
              border: Border.all(color: kPurple, width: 3),
              boxShadow: const [
                BoxShadow(color: Colors.black12, blurRadius: 10),
              ],
            ),
            child: const Center(
              child: Icon(Icons.add, color: kPurple, size: 36),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Add New',
            style: TextStyle(color: kPurple, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _AvatarTile extends StatelessWidget {
  final String url;
  final String name;
  const _AvatarTile(this.url, this.name, {super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 18),
      child: Column(
        children: [
          CircleAvatar(radius: 41, backgroundImage: NetworkImage(url)),
          const SizedBox(height: 8),
          SizedBox(
            width: 100,
            child: Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800,color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

class _TxRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final bool negative;
  const _TxRow(
    this.icon,
    this.title,
    this.subtitle,
    this.amount,
    this.negative, {
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kSidePadding,
        vertical: 8,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: kSoftLavender,
            child: Icon(icon, color: kPurple, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.black38,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: negative
                  ? const Color(0xFFE53935)
                  : const Color(0xFF1AAE55),
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right_rounded, color: Colors.black26),
        ],
      ),
    );
  }
}

/// ===== DRAGGABLE / SNAP BOTTOM SHEET =====
class _ServicesSheet extends StatelessWidget {
  const _ServicesSheet();

  @override
  Widget build(BuildContext context) {
    // Transparent backdrop + rounded white sheet with snap + drag.
    return DraggableScrollableSheet(
      initialChildSize: 0.78,
      minChildSize: 0.62,
      maxChildSize: 0.98,
      snap: true,
      snapSizes: const [0.78, 0.98],
      builder: (context, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: kSheetRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 24,
                offset: Offset(0, -8),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: CustomScrollView(
              controller: controller,
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(child: _sheetHeader()),
                const SliverToBoxAdapter(
                  child: _GridRow(
                    items: [
                      _GridItem(Icons.sync_alt_rounded, 'Transfer'),
                      _GridItem(
                        Icons.account_balance_wallet_outlined,
                        'Top Up',
                      ),
                      _GridItem(Icons.download_rounded, 'Withdraw'),
                      _GridItem(Icons.download_outlined, 'Request'),
                    ],
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 22)),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: kSidePadding),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Payment List',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 10)),
                const SliverToBoxAdapter(
                  child: _GridRow(
                    items: [
                      _GridItem(Icons.smartphone, 'Pulsa & Data'),
                      _GridItem(Icons.flash_on, 'Electricity'),
                      _GridItem(
                        Icons.airplane_ticket_outlined,
                        'Online\nTicket',
                      ),
                      _GridItem(Icons.school_outlined, 'Education'),
                    ],
                  ),
                ),
                const SliverToBoxAdapter(
                  child: _GridRow(
                    items: [
                      _GridItem(Icons.favorite_border, 'Insurance'),
                      _GridItem(Icons.stacked_line_chart, 'Invest'),
                      _GridItem(Icons.wifi_rounded, 'Internet &\nTV Cable'),
                      _GridItem(
                        Icons.sports_esports_outlined,
                        'Games\nVoucher',
                      ),
                    ],
                  ),
                ),
                const SliverToBoxAdapter(
                  child: _GridRow(
                    items: [
                      _GridItem(Icons.account_balance_wallet, 'E-Money'),
                      _GridItem(Icons.water_drop_outlined, 'Water'),
                      _GridItem(Icons.shopping_bag_outlined, 'E-Commerce'),
                      _GridItem(Icons.podcasts_outlined, 'Streaming'),
                    ],
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.of(context).padding.bottom + 24,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _sheetHeader() {
    return Column(
      children: [
        const SizedBox(height: 10),
        Container(
          width: 60,
          height: 6,
          decoration: BoxDecoration(
            color: Colors.black12,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.06),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 10, 8),
              child: Row(
                children: const [
                  Text(
                    'Main Menu',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                  ),
                  Spacer(),
                  _EditMenuLink(),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EditMenuLink extends StatelessWidget {
  const _EditMenuLink();
  @override
  Widget build(BuildContext context) {
    return Text(
      'Edit Menu',
      style: const TextStyle(color: kMint, fontWeight: FontWeight.w800),
    );
  }
}

class _GridRow extends StatelessWidget {
  final List<_GridItem> items;
  const _GridRow({required this.items, super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: items
            .map(
              (e) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: _GridTile(item: e),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _GridItem {
  final IconData icon;
  final String label;
  const _GridItem(this.icon, this.label);
}

class _GridTile extends StatelessWidget {
  final _GridItem item;
  const _GridTile({required this.item, super.key});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      CircleAvatar(
        radius: 36,
        backgroundColor: kSoftLavender,
        child: Icon(item.icon, size: 28, color: kPurple),
      ),
      const SizedBox(height: 12),
      Text(
        item.label,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
      ),
    ],
  );
}

/// ===== Simple placeholders for other tabs =====
class PlaceholderScreen extends StatelessWidget {
  final String label;
  const PlaceholderScreen(this.label, {super.key});
  @override
  Widget build(BuildContext context) => Center(
    child: Text(
      label,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
    ),
  );
}