import 'package:flutter/material.dart';
import '../widgets/widgets.dart';
import '../mock_data.dart';
import '../widgets/send_money_modal.dart';
import '../widgets/transaction_widgets.dart';
import 'dashboard_body.dart'; // <-- Import the new file

class KoinsaveDashboardScreen extends StatefulWidget {
  const KoinsaveDashboardScreen({Key? key}) : super(key: key);

  @override
  State<KoinsaveDashboardScreen> createState() =>
      _KoinsaveDashboardScreenState();
}

class _KoinsaveDashboardScreenState extends State<KoinsaveDashboardScreen> {
  bool _balanceHidden = false; // For balance hiding

  void _showSendMoneyModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SendMoneyModal(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              // Desktop layout
              return _buildDesktopLayout(context);
            } else {
              // Mobile layout
              return _buildMobileLayout(context);
            }
          },
        ),
      ),
      bottomNavigationBar: _buildBottomSendMoneyButton(context),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([
            _buildHeader(context),
            UserBalanceCard(
              balanceHidden: _balanceHidden,
              onToggleBalance: () {
                setState(() {
                  _balanceHidden = !_balanceHidden;
                });
              },
              showActions: true,
            ),
            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Recent Transactions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: koinsaveDarkGray,
                ),
              ),
            ),
            const SizedBox(height: 10),
          ]),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              return TransactionItem(transaction: mockTransactions[index]);
            }, childCount: mockTransactions.length),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double horizontalPadding = screenWidth > 800 ? 20.0 : 10.0;

    return Padding(
      padding: EdgeInsets.all(horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 10),
          // Expanded Balance Card
          Expanded(
            flex: 2,
            child: UserBalanceCard(
              balanceHidden: _balanceHidden,
              onToggleBalance: () {
                setState(() {
                  _balanceHidden = !_balanceHidden;
                });
              },
              showActions: false, // Hide actions in card on desktop
            ),
          ),
          const SizedBox(height: 30),
          // Recent Transactions Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.0),
            child: Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: koinsaveDarkGray,
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Expanded Transaction List
          Expanded(
            flex: 3,
            child: ListView.builder(
              itemCount: mockTransactions.length,
              itemBuilder: (context, index) {
                return TransactionItem(transaction: mockTransactions[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(
          top: 15.0,
          left: 20.0,
          right: 20.0,
          bottom: 20.0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Hello, Abdulhakim',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: koinsaveDarkGray,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Row(
              children: [
                const Icon(
                  Icons.notifications_none,
                  color: koinsaveDarkGray,
                  size: 28,
                ),
                const SizedBox(width: 15),
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    color: koinsaveDarkGray,
                    size: 28,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSendMoneyButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
      child: ElevatedButton(
        onPressed: () => _showSendMoneyModal(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: koinsaveGreen,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 5,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.send, color: Colors.white),
            SizedBox(width: 10),
            Text(
              'Send Money',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
