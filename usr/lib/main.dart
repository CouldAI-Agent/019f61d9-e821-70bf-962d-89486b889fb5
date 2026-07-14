import 'package:flutter/material.dart';

void main() {
  runApp(const CreatorEconomyApp());
}

class CreatorEconomyApp extends StatelessWidget {
  const CreatorEconomyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Creator Economy Insights',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6200EE),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardTheme(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey.withOpacity(0.2)),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
      },
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
      appBar: AppBar(
        title: const Text('The Creator Economy'),
        backgroundColor: Theme.of(context).colorScheme.surface,
        scrolledUnderElevation: 2,
        centerTitle: false,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 900;
            final isTablet = constraints.maxWidth > 600 && constraints.maxWidth <= 900;
            
            int crossAxisCount = 1;
            if (isDesktop) crossAxisCount = 4;
            else if (isTablet) crossAxisCount = 2;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'The Rise & Financial Realities',
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'An overview of market growth, revenue distribution, and the truth behind making a living as a creator.',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: isDesktop ? 1.5 : (isTablet ? 1.8 : 2.0),
                    ),
                    delegate: SliverChildListDelegate([
                      const StatCard(
                        title: 'Total Market Size',
                        value: '\$250B+',
                        subtitle: 'Estimated value in 2024',
                        icon: Icons.monetization_on,
                        color: Colors.green,
                      ),
                      const StatCard(
                        title: 'Global Creators',
                        value: '200M+',
                        subtitle: 'Anyone monetizing content',
                        icon: Icons.people,
                        color: Colors.blue,
                      ),
                      const StatCard(
                        title: 'Full-time Earners',
                        value: '4.2%',
                        subtitle: 'Making a livable wage (>50k)',
                        icon: Icons.work,
                        color: Colors.orange,
                      ),
                      const StatCard(
                        title: 'Top 1% Share',
                        value: '90%',
                        subtitle: 'Of total platform revenue',
                        icon: Icons.pie_chart,
                        color: Colors.red,
                      ),
                    ]),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: isDesktop 
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _buildIncomeDistributionCard(context)),
                              const SizedBox(width: 24),
                              Expanded(child: _buildPlatformTakeRatesCard(context)),
                            ],
                          )
                        : Column(
                            children: [
                              _buildIncomeDistributionCard(context),
                              const SizedBox(height: 24),
                              _buildPlatformTakeRatesCard(context),
                            ],
                          ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'The Middle Class Reality',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Despite the massive total market value of the creator economy, the wealth is highly concentrated. Unlike traditional economies with a large middle class, the creator space follows a power-law distribution. The platforms own the algorithms and audience, while creators bear the production costs and volatility.',
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
                            ),
                            const SizedBox(height: 16),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _buildChip(context, 'Burnout', Icons.battery_alert),
                                _buildChip(context, 'Algorithm Dependency', Icons.psychology),
                                _buildChip(context, 'Income Volatility', Icons.trending_down),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: SizedBox(height: 48),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildChip(BuildContext context, String label, IconData icon) {
    return Chip(
      avatar: Icon(icon, size: 16, color: Theme.of(context).colorScheme.primary),
      label: Text(label),
      backgroundColor: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
      side: BorderSide.none,
    );
  }

  Widget _buildIncomeDistributionCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Primary Revenue Streams',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildProgressRow(context, 'Brand Deals / Sponsorships', 0.65, Colors.purple),
            const SizedBox(height: 16),
            _buildProgressRow(context, 'Platform Ad Share', 0.20, Colors.red),
            const SizedBox(height: 16),
            _buildProgressRow(context, 'Merch & Products', 0.10, Colors.teal),
            const SizedBox(height: 16),
            _buildProgressRow(context, 'Fan Subscriptions', 0.05, Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildPlatformTakeRatesCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Platform Take Rates (The Middlemen)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildPlatformRow(context, 'Apple/Google App Store', '30%'),
            const Divider(height: 24),
            _buildPlatformRow(context, 'YouTube (AdSense)', '45%'),
            const Divider(height: 24),
            _buildPlatformRow(context, 'Twitch (Subscriptions)', '50%'),
            const Divider(height: 24),
            _buildPlatformRow(context, 'Patreon', '5 - 12%'),
            const Divider(height: 24),
            _buildPlatformRow(context, 'Substack', '10%'),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressRow(BuildContext context, String label, double value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            Text('${(value * 100).toInt()}%'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: value,
          backgroundColor: color.withOpacity(0.1),
          color: color,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildPlatformRow(BuildContext context, String platform, String rate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(platform, style: const TextStyle(fontSize: 16)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            rate,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
