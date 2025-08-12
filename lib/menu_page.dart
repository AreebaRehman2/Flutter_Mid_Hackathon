import 'package:flutter/material.dart';
import 'package:quickcash/home_page.dart';
import 'package:quickcash/transfer_screen.dart';

class MenuPage extends StatelessWidget {
  final List<Map<String, dynamic>> mainMenuItems = [
    {'icon': Icons.sync_alt_rounded, 'label': 'Transfer'},
    {'icon': Icons.account_balance_wallet_outlined, 'label': 'Top Up'},
    {'icon': Icons.download_rounded, 'label': 'Withdraw'},
    {'icon': Icons.download_outlined, 'label': 'Request'},
  ];

  final List<Map<String, dynamic>> paymentItems = [
    {'icon': Icons.smartphone, 'label': 'Pulsa & Data'},
    {'icon': Icons.flash_on, 'label': 'Electricity'},
    {'icon': Icons.airplane_ticket_outlined, 'label': 'Online Ticket'},
    {'icon': Icons.school_outlined, 'label': 'Education'},
    {'icon': Icons.favorite_border, 'label': 'Insurance'},
    {'icon': Icons.stacked_line_chart, 'label': 'Invest'},
    {'icon': Icons.wifi_rounded, 'label': 'Internet & TV Cable'},
    {'icon': Icons.sports_esports_outlined, 'label': 'Games Voucher'},
    {'icon': Icons.account_balance_wallet, 'label': 'E-Money'},
    {'icon': Icons.water_drop_outlined, 'label': 'Water'},
    {'icon': Icons.shopping_bag_outlined, 'label': 'E-Commerce'},
    {'icon': Icons.podcasts_outlined, 'label': 'Streaming'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // Purple header
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                kSidePadding,
                12,
                kSidePadding,
                20,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [kPurple, kPurpleDark],
                  begin: Alignment(-0.8, -1),
                  end: Alignment(1, 1),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.white24,
                          child: Icon(
                            Icons.monetization_on,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "QuickCash",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Spacer(),
                        _pointsPill(),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Your Balance",
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Text(
                          "Rp 24.321.900",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.visibility_off_outlined,
                          color: Colors.white70,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // White rounded container
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              padding: const EdgeInsets.all(kSidePadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  // Main Menu
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Main Menu",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Edit Menu",
                        style: TextStyle(
                          color: kMint,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildGrid(context, mainMenuItems),

                  // Payment List
                  const Text(
                    "Payment List",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildGrid(context, paymentItems),
                ],
              ),
            ),
          ),

          // Bottom space
          SliverToBoxAdapter(child: SizedBox(height: _bottomSpacer(context))),
        ],
      ),
    );
  }

  Widget _buildGrid(BuildContext context, List<Map<String, dynamic>> items) {
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children:
          items.map((item) {
            return InkWell(
              onTap: () {
                if (item['label'] == 'Transfer') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TransferScreen()),
                  );
                }
              },
              child: Column(
                children: [
                  CircleAvatar(
                    backgroundColor: kSoftLavender,
                    child: Icon(item['icon'], color: kPurple),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['label'],
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black, fontSize: 12),
                  ),
                ],
              ),
            );
          }).toList(),
    );
  }

  // points pill from home page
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

  // bottom spacer helper from home page
  double _bottomSpacer(BuildContext context) {
    final safe = MediaQuery.of(context).viewPadding.bottom;
    return kBottomBarHeight + (kFabDiameter * .9) + 28 + safe;
  }
}


