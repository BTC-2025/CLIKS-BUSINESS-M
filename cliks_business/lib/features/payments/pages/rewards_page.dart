import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../widgets/app_ui_kit.dart';

class RewardsPage extends ConsumerStatefulWidget {
  const RewardsPage({super.key});

  @override
  ConsumerState<RewardsPage> createState() => _RewardsPageState();
}

class _RewardsPageState extends ConsumerState<RewardsPage> {
  int _activeTab = 0;

  // Program & Earning Rules
  bool _programActive = true;
  final TextEditingController _programNameCtrl =
      TextEditingController(text: 'Cliks VIP Rewards');
  final TextEditingController _spendPerPointCtrl =
      TextEditingController(text: '100');
  final TextEditingController _minSpendCtrl = TextEditingController(text: '0');
  bool _roundDownPoints = true;

  // Redemption & Value
  final TextEditingController _pointValueCtrl =
      TextEditingController(text: '0.01');
  final TextEditingController _minPointsRedeemCtrl =
      TextEditingController(text: '10');
  final TextEditingController _maxClaimPctCtrl =
      TextEditingController(text: '50');
  final TextEditingController _maxPointsCapCtrl =
      TextEditingController(text: '5000');
  String _expiryPolicy = 'Never Expire (Lifetime validity)';

  // VIP Membership Tiers
  bool _tiersEnabled = true;
  late List<Map<String, dynamic>> _tiers;

  // Customer Balances & Search/Filter
  final TextEditingController _customerSearchCtrl = TextEditingController();
  String _selectedTierFilter = 'All VIP Tiers';
  late List<Map<String, dynamic>> _customerBalances;
  late List<Map<String, dynamic>> _auditLogs;

  // Receipt & Display
  bool _printBalanceOnReceipt = true;
  bool _printEarnedOnInvoice = true;
  bool _smsWhatsAppAlerts = false;

  @override
  void initState() {
    super.initState();
    _initDefaults();
  }

  void _initDefaults() {
    _programActive = true;
    _programNameCtrl.text = 'Cliks VIP Rewards';
    _spendPerPointCtrl.text = '100';
    _minSpendCtrl.text = '0';
    _roundDownPoints = true;

    _pointValueCtrl.text = '0.01';
    _minPointsRedeemCtrl.text = '10';
    _maxClaimPctCtrl.text = '50';
    _maxPointsCapCtrl.text = '5000';
    _expiryPolicy = 'Never Expire (Lifetime validity)';

    _tiersEnabled = true;
    _tiers = [
      {
        'badgeBg': const Color(0xFFFEF3C7),
        'badgeText': const Color(0xFFB45309),
        'multColor': const Color(0xFFD97706),
        'nameCtrl': TextEditingController(text: 'Bronze Club'),
        'spendCtrl': TextEditingController(text: '0'),
        'multCtrl': TextEditingController(text: '1'),
        'perksCtrl': TextEditingController(
          text: 'Standard earning rate (1x), Birthday bonus',
        ),
      },
      {
        'badgeBg': const Color(0xFFF1F5F9),
        'badgeText': const Color(0xFF334155),
        'multColor': const Color(0xFF475569),
        'nameCtrl': TextEditingController(text: 'Silver Star'),
        'spendCtrl': TextEditingController(text: '5000'),
        'multCtrl': TextEditingController(text: '1.25'),
        'perksCtrl': TextEditingController(
          text: '1.25x Points multiplier + Early access to seasonal sales',
        ),
      },
      {
        'badgeBg': const Color(0xFFFEF9C3),
        'badgeText': const Color(0xFFA16207),
        'multColor': const Color(0xFFCA8A04),
        'nameCtrl': TextEditingController(text: 'Gold Premier'),
        'spendCtrl': TextEditingController(text: '15000'),
        'multCtrl': TextEditingController(text: '1.5'),
        'perksCtrl': TextEditingController(
          text: '1.5x Points multiplier + Priority express service',
        ),
      },
      {
        'badgeBg': const Color(0xFFEEF2FF),
        'badgeText': const Color(0xFF4338CA),
        'multColor': const Color(0xFF4F46E5),
        'nameCtrl': TextEditingController(text: 'Platinum Elite'),
        'spendCtrl': TextEditingController(text: '50000'),
        'multCtrl': TextEditingController(text: '2'),
        'perksCtrl': TextEditingController(
          text: '2x Points on all purchases + Dedicated VIP manager',
        ),
      },
    ];

    _customerBalances = [
      {
        'name': 'ravinew2004',
        'email': 'ravinew2004@bnxmail.com',
        'phone': '—',
        'tier': 'Platinum Elite (2x)',
        'lifetimeSpend': 212444990300.0,
        'points': 1908435845,
      },
      {
        'name': 'sanjay123',
        'email': 'sanjay123@bnxmail.com',
        'phone': '—',
        'tier': 'Platinum Elite (2x)',
        'lifetimeSpend': 55550865042.0,
        'points': 555507736,
      },
      {
        'name': 'Ravi kumar',
        'email': 'santhoshhhhhhh@bnxmail.com',
        'phone': '9587456522',
        'tier': 'Platinum Elite (2x)',
        'lifetimeSpend': 2362551091.0,
        'points': 33625362,
      },
      {
        'name': 'sdkhjcb',
        'email': 'kdhjfsb123@bnxmail.com',
        'phone': '9283923847',
        'tier': 'Platinum Elite (2x)',
        'lifetimeSpend': 1180005191.0,
        'points': 11800288,
      },
      {
        'name': 'vincent1182003',
        'email': 'vincent1182003@bnxmail.com',
        'phone': '—',
        'tier': 'Platinum Elite (2x)',
        'lifetimeSpend': 381458.0,
        'points': 3814,
      },
      {
        'name': 'ramani',
        'email': 'ramaniteam123@bnxmail.com',
        'phone': '9876543210',
        'tier': 'Gold Premier (1.5x)',
        'lifetimeSpend': 24500.0,
        'points': 0,
      },
      {
        'name': 'Varshini',
        'email': 'varshini@bnxmail.com',
        'phone': '9840123456',
        'tier': 'Gold Premier (1.5x)',
        'lifetimeSpend': 18900.0,
        'points': 0,
      },
      {
        'name': 'Kiran Traders',
        'email': 'kiran@bnxmail.com',
        'phone': '9123456780',
        'tier': 'Silver Star (1.25x)',
        'lifetimeSpend': 9400.0,
        'points': 120,
      },
      {
        'name': 'Meenakshi Stores',
        'email': 'meenakshi@bnxmail.com',
        'phone': '—',
        'tier': 'Silver Star (1.25x)',
        'lifetimeSpend': 6100.0,
        'points': 65,
      },
      {
        'name': 'Walk-in Guest A',
        'email': '',
        'phone': '9000011111',
        'tier': 'Bronze Club (1x)',
        'lifetimeSpend': 1200.0,
        'points': 12,
      },
      {
        'name': 'Walk-in Guest B',
        'email': '',
        'phone': '—',
        'tier': 'Bronze Club (1x)',
        'lifetimeSpend': 450.0,
        'points': 0,
      },
      {
        'name': 'Arjun Enterprises',
        'email': 'arjun@bnxmail.com',
        'phone': '9988776655',
        'tier': 'Bronze Club (1x)',
        'lifetimeSpend': 0.0,
        'points': 0,
      },
    ];

    _auditLogs = [
      {
        'dateTime': '12/12/2026, 11:25:31',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': false,
        'delta': -836,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:31',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': true,
        'delta': 36,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:30',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': false,
        'delta': -836,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:30',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': true,
        'delta': 36,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:26',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': false,
        'delta': -836,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:26',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': true,
        'delta': 36,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:25',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': false,
        'delta': -836,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
      {
        'dateTime': '12/12/2026, 11:25:25',
        'customer': 'Customer',
        'type': 'EARNED',
        'isPositive': true,
        'delta': 36,
        'balanceAfter': '—',
        'reference': 'Invoice #POS-607267',
      },
    ];
  }

  @override
  void dispose() {
    _programNameCtrl.dispose();
    _spendPerPointCtrl.dispose();
    _minSpendCtrl.dispose();
    _pointValueCtrl.dispose();
    _minPointsRedeemCtrl.dispose();
    _maxClaimPctCtrl.dispose();
    _maxPointsCapCtrl.dispose();
    _customerSearchCtrl.dispose();
    for (final t in _tiers) {
      (t['nameCtrl'] as TextEditingController).dispose();
      (t['spendCtrl'] as TextEditingController).dispose();
      (t['multCtrl'] as TextEditingController).dispose();
      (t['perksCtrl'] as TextEditingController).dispose();
    }
    super.dispose();
  }

  String _formatIndianInt(int number) {
    final s = number.abs().toString();
    if (s.length <= 3) return number < 0 ? '-$s' : s;
    final last3 = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final chunks = <String>[];
    while (rest.length > 2) {
      chunks.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) chunks.insert(0, rest);
    final formatted = '${chunks.join(',')},$last3';
    return number < 0 ? '-$formatted' : formatted;
  }

  String _formatCommaInt(int number) {
    final s = number.abs().toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      final posFromEnd = s.length - i;
      buf.write(s[i]);
      if (posFromEnd > 1 && posFromEnd % 3 == 1) {
        buf.write(',');
      }
    }
    return number < 0 ? '-${buf.toString()}' : buf.toString();
  }

  String _formatCurrency(double value, {bool decimals = true}) {
    final intPart = value.truncate();
    final formattedInt = _formatIndianInt(intPart);
    if (!decimals) return '₹$formattedInt';
    final frac = ((value - intPart).abs() * 100).round().toString().padLeft(2, '0');
    return '₹$formattedInt.$frac';
  }

  double get _pointValue {
    final v = double.tryParse(_pointValueCtrl.text.trim()) ?? 0.01;
    return v >= 0 ? v : 0.01;
  }

  int get _activeMembersCount =>
      _customerBalances.where((c) => ((c['points'] as int?) ?? 0) > 0).length;

  int get _totalActivePoints => _customerBalances.fold<int>(
        0,
        (sum, c) => sum + ((c['points'] as int?) ?? 0),
      );

  int get _totalPointsRedeemed => 1070763;

  int get _totalPointsIssued => _totalActivePoints + _totalPointsRedeemed + 116961216;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 760;
    final paddingVal = isMobile ? 14.0 : 28.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(paddingVal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isMobile),
            const SizedBox(height: 18),
            _buildProgramBanner(isMobile),
            const SizedBox(height: 18),
            _buildKpiGrid(isMobile),
            const SizedBox(height: 22),
            _buildTabBar(isMobile),
            const SizedBox(height: 20),
            _buildActiveTabContent(isMobile),
            const SizedBox(height: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isMobile) {
    final titleBlock = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: isMobile ? 42 : 48,
          height: isMobile ? 42 : 48,
          decoration: BoxDecoration(
            color: const Color(0xFF14532D),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(LucideIcons.award, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 10,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'Loyalty Points & Rewards',
                    style: TextStyle(
                      fontSize: isMobile ? 19 : 24,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: _programActive
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      _programActive ? '• Program Active' : '• Program Paused',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: _programActive
                            ? const Color(0xFF15803D)
                            : const Color(0xFFB91C1C),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              const Text(
                'Configure points earning rules, redemption values, VIP membership tiers, and manage customer reward balances.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ],
    );

    final actionButtons = Wrap(
      spacing: 10,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: () {
            setState(() {
              _initDefaults();
            });
            AppSnackbar.show(
              context,
              'Loyalty program settings reset to defaults.',
              type: SnackType.info,
            );
          },
          icon: const Icon(LucideIcons.refreshCw, size: 14),
          label: const Text(
            'Reset Defaults',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF334155),
            backgroundColor: Colors.white,
            side: const BorderSide(color: Color(0xFFE2E8F0)),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        ElevatedButton.icon(
          onPressed: () {
            AppSnackbar.show(
              context,
              'All Loyalty Points & Rewards customizations saved.',
              type: SnackType.success,
            );
          },
          icon: const Icon(LucideIcons.circleCheck, size: 14),
          label: const Text(
            'Save All Customizations',
            style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF14532D),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        titleBlock,
        const SizedBox(height: 14),
        actionButtons,
      ],
    );
  }

  Widget _buildProgramBanner(bool isMobile) {
    final programName = _programNameCtrl.text.trim().isEmpty
        ? 'Cliks VIP Rewards'
        : _programNameCtrl.text.trim();
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 18,
        vertical: isMobile ? 12 : 14,
      ),
      decoration: BoxDecoration(
        color: _programActive ? const Color(0xFFECFDF5) : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _programActive ? const Color(0xFFA7F3D0) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _programActive ? const Color(0xFFD1FAE5) : const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              LucideIcons.sparkles,
              size: 18,
              color: _programActive ? const Color(0xFF059669) : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Customer Loyalty Program: $programName',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _programActive
                      ? 'Points are actively earned on POS/Sales invoices and redeemable by customers.'
                      : 'Program is currently paused. Customers will not earn new points until reactivated.',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: _programActive ? const Color(0xFF047857) : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () => setState(() => _programActive = !_programActive),
            borderRadius: BorderRadius.circular(8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Active',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(width: 6),
                Checkbox(
                  value: _programActive,
                  activeColor: const Color(0xFF15803D),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  onChanged: (v) => setState(() => _programActive = v ?? true),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKpiGrid(bool isMobile) {
    final totalLiability = _totalActivePoints * _pointValue;
    final cards = [
      _KpiItem(
        title: 'ACTIVE MEMBERS',
        value: '$_activeMembersCount',
        subtitle: 'out of ${_customerBalances.length} registered customers',
        subtitleColor: const Color(0xFF64748B),
        icon: LucideIcons.users,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF15803D),
      ),
      _KpiItem(
        title: 'TOTAL POINTS ISSUED',
        value: '${_formatCommaInt(_totalPointsIssued)} pts',
        subtitle: 'Lifetime rewards granted',
        subtitleColor: const Color(0xFF16A34A),
        icon: LucideIcons.coins,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF15803D),
      ),
      _KpiItem(
        title: 'TOTAL POINTS REDEEMED',
        value: '${_formatCommaInt(_totalPointsRedeemed)} pts',
        subtitle: 'Claimed on sales invoices',
        subtitleColor: const Color(0xFF64748B),
        icon: LucideIcons.receipt,
        iconBg: const Color(0xFFFEF3C7),
        iconColor: const Color(0xFFD97706),
      ),
      _KpiItem(
        title: 'OUTSTANDING POINTS LIABILITY',
        value: _formatCurrency(totalLiability),
        subtitle: '${_formatCommaInt(_totalActivePoints)} active points held',
        subtitleColor: const Color(0xFF64748B),
        icon: LucideIcons.crown,
        iconBg: const Color(0xFFEEF2FF),
        iconColor: const Color(0xFF6366F1),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cols = width >= 980 ? 4 : (width >= 560 ? 2 : 1);
        const spacing = 14.0;
        final cardWidth = (width - spacing * (cols - 1)) / cols;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: cards.map((card) {
            return SizedBox(
              width: cardWidth,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            card.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: card.iconBg,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(card.icon, size: 15, color: card.iconColor),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        card.value,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      card.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: card.subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildTabBar(bool isMobile) {
    final tabs = [
      (label: 'Earning Rules', icon: LucideIcons.coins),
      (label: 'Redemption & Value', icon: LucideIcons.banknote),
      (label: 'VIP Membership Tiers', icon: LucideIcons.crown),
      (label: 'Customer Balances (${_customerBalances.length})', icon: LucideIcons.users),
      (label: 'Transaction Audit Trail', icon: LucideIcons.layers),
      (label: 'Receipt & Display', icon: LucideIcons.settings),
    ];

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tabs.asMap().entries.map((entry) {
            final idx = entry.key;
            final tab = entry.value;
            final selected = _activeTab == idx;
            return InkWell(
              onTap: () => setState(() => _activeTab = idx),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: selected ? const Color(0xFF15803D) : Colors.transparent,
                      width: 2.2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      tab.icon,
                      size: 15,
                      color: selected ? const Color(0xFF15803D) : const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      tab.label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                        color: selected ? const Color(0xFF15803D) : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildActiveTabContent(bool isMobile) {
    switch (_activeTab) {
      case 0:
        return _buildEarningRulesTab(isMobile);
      case 1:
        return _buildRedemptionTab(isMobile);
      case 2:
        return _buildVipTiersTab(isMobile);
      case 3:
        return _buildCustomerBalancesTab(isMobile);
      case 4:
        return _buildAuditTrailTab(isMobile);
      case 5:
        return _buildReceiptDisplayTab(isMobile);
      default:
        return _buildEarningRulesTab(isMobile);
    }
  }

  InputDecoration _fieldDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF15803D), width: 1.4),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
          color: Color(0xFF334155),
        ),
      ),
    );
  }

  // ─── TAB 1: EARNING RULES ────────────────────────────────────────────────
  Widget _buildEarningRulesTab(bool isMobile) {
    final spendRate = double.tryParse(_spendPerPointCtrl.text.trim()) ?? 100.0;
    final rawSample = spendRate > 0 ? (500.0 / spendRate) : 0.0;
    final samplePointsStr = _roundDownPoints
        ? rawSample.floor().toString()
        : rawSample.toStringAsFixed(1);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 660),
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(LucideIcons.coins, size: 18, color: Color(0xFF15803D)),
                SizedBox(width: 8),
                Text(
                  'Base Points Earning Rate',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _fieldLabel('LOYALTY PROGRAM DISPLAY NAME'),
            TextField(
              controller: _programNameCtrl,
              decoration: _fieldDecoration(),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            _fieldLabel('AMOUNT TO SPEND TO EARN 1 POINT (₹)'),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text(
                  '₹',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF64748B)),
                ),
                SizedBox(
                  width: 110,
                  child: TextField(
                    controller: _spendPerPointCtrl,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                    decoration: _fieldDecoration(),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const Text(
                  'spent = 1 Loyalty Point',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF334155)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'e.g. Setting ₹100 means a customer spending ₹500 earns 5 points.',
              style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            _fieldLabel('MINIMUM INVOICE SPEND TO QUALIFY (₹)'),
            TextField(
              controller: _minSpendCtrl,
              keyboardType: TextInputType.number,
              decoration: _fieldDecoration(),
            ),
            const SizedBox(height: 6),
            const Text(
              "Orders below this amount won't generate points. Set to 0 to reward all orders.",
              style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Round down points (No decimals)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'e.g. Spending ₹150 with a ₹100 rate awards 1 point instead of 1.5.',
                          style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                  Checkbox(
                    value: _roundDownPoints,
                    activeColor: const Color(0xFF15803D),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    onChanged: (v) => setState(() => _roundDownPoints = v ?? true),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFA7F3D0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(LucideIcons.sparkles, size: 14, color: Color(0xFF15803D)),
                      SizedBox(width: 6),
                      Text(
                        'LIVE CALCULATION PREVIEW',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF15803D),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'On a sample invoice of ₹500, the customer will earn:',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF065F46)),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$samplePointsStr Points',
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF065F46),
                    ),
                  ),
                  if (_tiersEnabled) ...[
                    const SizedBox(height: 6),
                    const Text(
                      'VIP Tiers are Active: Customers in higher tiers receive up to 2x multiplier bonus points.',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF15803D),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── TAB 2: REDEMPTION & VALUE ───────────────────────────────────────────
  Widget _buildRedemptionTab(bool isMobile) {
    final discount100 = 100 * _pointValue;

    final leftCard = Container(
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(LucideIcons.banknote, size: 18, color: Color(0xFF15803D)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Point Monetary Valuation & Limits',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _fieldLabel('VALUE OF 1 LOYALTY POINT (₹)'),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                '1 pt = ₹',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: Color(0xFF334155)),
              ),
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _pointValueCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                  decoration: _fieldDecoration(),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const Text(
                'discount',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Set to 1.00 for 1 point = ₹1, or 0.50 for 1 point = 50 paise.',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 16),
          _fieldLabel('MINIMUM POINTS REQUIRED BEFORE REDEEMING'),
          TextField(
            controller: _minPointsRedeemCtrl,
            keyboardType: TextInputType.number,
            decoration: _fieldDecoration(),
          ),
          const SizedBox(height: 6),
          const Text(
            'Customer must accumulate at least this balance before redemption is unlocked. Set to 0 for no minimum restriction.',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 16),
          _fieldLabel('MAX CLAIM PERCENTAGE OF INVOICE TOTAL (%)'),
          Row(
            children: [
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _maxClaimPctCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                  decoration: _fieldDecoration(),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                '%',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Prevents 100% free bills by capping redemption (e.g. max 50% of the invoice can be paid with points).',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 16),
          _fieldLabel('MAXIMUM POINTS CAP PER ORDER'),
          TextField(
            controller: _maxPointsCapCtrl,
            keyboardType: TextInputType.number,
            decoration: _fieldDecoration(),
          ),
          const SizedBox(height: 6),
          const Text(
            'Maximum number of points that can be redeemed in a single transaction.',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );

    final rightCard = Container(
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(LucideIcons.calendar, size: 18, color: Color(0xFF475569)),
              SizedBox(width: 8),
              Text(
                'Points Expiry Policy',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _fieldLabel('POINTS VALIDITY DURATION'),
          DropdownButtonFormField<String>(
            value: _expiryPolicy,
            isExpanded: true,
            decoration: _fieldDecoration(),
            items: const [
              'Never Expire (Lifetime validity)',
              '3 Months',
              '6 Months',
              '12 Months',
              '24 Months',
            ]
                .map((e) => DropdownMenuItem(value: e, child: Text(e, overflow: TextOverflow.ellipsis)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _expiryPolicy = v);
            },
          ),
          const SizedBox(height: 6),
          const Text(
            'Unused points will automatically retire after this validity duration.',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBFDBFE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(LucideIcons.sparkles, size: 14, color: Color(0xFF2563EB)),
                    SizedBox(width: 6),
                    Text(
                      'REDEMPTION VALUE PREVIEW',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'If a customer redeems 100 points, their bill discount is:',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF1E3A8A)),
                ),
                const SizedBox(height: 4),
                Text(
                  '₹${discount100.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1D4ED8),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '(At ₹${_pointValue.toStringAsFixed(2)} per point)',
                  style: const TextStyle(fontSize: 11.5, color: Color(0xFF2563EB)),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (isMobile) {
      return Column(
        children: [
          leftCard,
          const SizedBox(height: 14),
          rightCard,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: leftCard),
        const SizedBox(width: 18),
        Expanded(child: rightCard),
      ],
    );
  }

  // ─── TAB 3: VIP MEMBERSHIP TIERS ─────────────────────────────────────────
  Widget _buildVipTiersTab(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.crown, size: 18, color: Color(0xFFD97706)),
                      SizedBox(width: 8),
                      Text(
                        'VIP Membership Tier Customization',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Customers automatically level up based on lifetime spending, unlocking point multipliers and exclusive perks.',
                    style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                  ),
                ],
              ),
              InkWell(
                onTap: () => setState(() => _tiersEnabled = !_tiersEnabled),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Tiers Enabled',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                    ),
                    const SizedBox(width: 6),
                    Checkbox(
                      value: _tiersEnabled,
                      activeColor: const Color(0xFF15803D),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      onChanged: (v) => setState(() => _tiersEnabled = v ?? true),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: _tiersEnabled ? const Color(0xFFECFDF5) : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _tiersEnabled ? const Color(0xFFA7F3D0) : const Color(0xFFE2E8F0),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  LucideIcons.circleCheck,
                  size: 16,
                  color: _tiersEnabled ? const Color(0xFF15803D) : const Color(0xFF64748B),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _tiersEnabled
                        ? 'VIP Membership Tiers are Active: Customers qualify for tiers based on lifetime spending and receive bonus points multipliers (1x to 2x) at checkout.'
                        : 'VIP Membership Tiers are currently disabled.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _tiersEnabled ? const Color(0xFF15803D) : const Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final cols = w >= 920 ? 3 : (w >= 580 ? 2 : 1);
              const spacing = 14.0;
              final cardW = (w - spacing * (cols - 1)) / cols;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: _tiers.map((tier) {
                  final nameCtrl = tier['nameCtrl'] as TextEditingController;
                  final spendCtrl = tier['spendCtrl'] as TextEditingController;
                  final multCtrl = tier['multCtrl'] as TextEditingController;
                  final perksCtrl = tier['perksCtrl'] as TextEditingController;
                  return SizedBox(
                    width: cardW,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: tier['badgeBg'] as Color,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  nameCtrl.text.isEmpty ? 'Tier' : nameCtrl.text,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: tier['badgeText'] as Color,
                                  ),
                                ),
                              ),
                              Text(
                                '${multCtrl.text.isEmpty ? '1' : multCtrl.text}x Multiplier',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: tier['multColor'] as Color,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          _fieldLabel('TIER NAME'),
                          TextField(
                            controller: nameCtrl,
                            decoration: _fieldDecoration(),
                            onChanged: (_) => setState(() {}),
                          ),
                          const SizedBox(height: 12),
                          _fieldLabel('MIN LIFETIME SPEND (₹)'),
                          TextField(
                            controller: spendCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _fieldDecoration(),
                          ),
                          const SizedBox(height: 12),
                          _fieldLabel('POINTS MULTIPLIER (E.G. 1.25X)'),
                          TextField(
                            controller: multCtrl,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: _fieldDecoration(),
                            onChanged: (_) => setState(() {}),
                          ),
                          const SizedBox(height: 12),
                          _fieldLabel('PERKS & PRIVILEGES'),
                          TextField(
                            controller: perksCtrl,
                            decoration: _fieldDecoration(),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── TAB 4: CUSTOMER BALANCES ────────────────────────────────────────────
  Widget _buildCustomerBalancesTab(bool isMobile) {
    final query = _customerSearchCtrl.text.trim().toLowerCase();
    final filtered = _customerBalances.where((c) {
      final name = (c['name'] ?? '').toString().toLowerCase();
      final email = (c['email'] ?? '').toString().toLowerCase();
      final phone = (c['phone'] ?? '').toString().toLowerCase();
      final tier = (c['tier'] ?? '').toString();
      final matchesQuery = query.isEmpty ||
          name.contains(query) ||
          email.contains(query) ||
          phone.contains(query);
      final matchesTier =
          _selectedTierFilter == 'All VIP Tiers' || tier.contains(_selectedTierFilter);
      return matchesQuery && matchesTier;
    }).toList();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 14 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.users, size: 17, color: Color(0xFF15803D)),
                      SizedBox(width: 8),
                      Text(
                        'Enrolled Customer Balances',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3),
                  Text(
                    'View live customer loyalty balances and credit or debit reward points manually with an audit record.',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: isMobile ? 190 : 220,
                    child: TextField(
                      controller: _customerSearchCtrl,
                      decoration: _fieldDecoration(hint: 'Search by name, phone...').copyWith(
                        prefixIcon: const Icon(LucideIcons.search, size: 15, color: Color(0xFF94A3B8)),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  SizedBox(
                    width: 145,
                    child: DropdownButtonFormField<String>(
                      value: _selectedTierFilter,
                      isExpanded: true,
                      decoration: _fieldDecoration(),
                      items: const [
                        'All VIP Tiers',
                        'Platinum Elite',
                        'Gold Premier',
                        'Silver Star',
                        'Bronze Club',
                      ]
                          .map((t) => DropdownMenuItem(value: t, child: Text(t, overflow: TextOverflow.ellipsis)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedTierFilter = v);
                      },
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {});
                      AppSnackbar.show(context, 'Customer loyalty balances refreshed.', type: SnackType.info);
                    },
                    icon: const Icon(LucideIcons.refreshCw, size: 13),
                    label: const Text('Refresh', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0F172A),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (!isMobile)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: const BoxDecoration(
                color: Color(0xFFF8FAFC),
                border: Border(
                  top: BorderSide(color: Color(0xFFE2E8F0)),
                  bottom: BorderSide(color: Color(0xFFE2E8F0)),
                ),
              ),
              child: const Row(
                children: [
                  Expanded(flex: 3, child: Text('CUSTOMER', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('PHONE / CONTACT', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('VIP TIER', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('LIFETIME SPEND', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('POINTS BALANCE', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('CURRENCY VALUE', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  SizedBox(width: 118, child: Text('ACTIONS', textAlign: TextAlign.right, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                ],
              ),
            ),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  'No matching customers found.',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                ),
              ),
            )
          else
            ...filtered.map((c) {
              final pts = (c['points'] as int?) ?? 0;
              final spend = (c['lifetimeSpend'] as double?) ?? 0.0;
              final currencyVal = pts * _pointValue;
              if (isMobile) {
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${c['name']}',
                                  style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                                ),
                                if ((c['email'] ?? '').toString().isNotEmpty)
                                  Text(
                                    '${c['email']}',
                                    style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                                  ),
                              ],
                            ),
                          ),
                          _tierBadge('${c['tier']}'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$pts pts (${_formatCurrency(currencyVal)})',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF15803D),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => _openAdjustPointsDialog(c),
                            icon: const Icon(LucideIcons.slidersHorizontal, size: 12),
                            label: const Text('Adjust Points', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF0F172A),
                              side: const BorderSide(color: Color(0xFFE2E8F0)),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${c['name']}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                          ),
                          if ((c['email'] ?? '').toString().isNotEmpty)
                            Text(
                              '${c['email']}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                            ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        '${c['phone']}',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF334155)),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: _tierBadge('${c['tier']}'),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        _formatCurrency(spend, decimals: false),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        '$pts pts',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: Color(0xFF15803D)),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        '₹${currencyVal.toStringAsFixed(2)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                      ),
                    ),
                    SizedBox(
                      width: 118,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton.icon(
                          onPressed: () => _openAdjustPointsDialog(c),
                          icon: const Icon(LucideIcons.slidersHorizontal, size: 12),
                          label: const Text('Adjust Points', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF0F172A),
                            side: const BorderSide(color: Color(0xFFE2E8F0)),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _tierBadge(String tierLabel) {
    final isPlat = tierLabel.contains('Platinum');
    final isGold = tierLabel.contains('Gold');
    final isSilver = tierLabel.contains('Silver');
    final bg = isPlat
        ? const Color(0xFFEEF2FF)
        : isGold
            ? const Color(0xFFFEF9C3)
            : isSilver
                ? const Color(0xFFF1F5F9)
                : const Color(0xFFFEF3C7);
    final fg = isPlat
        ? const Color(0xFF4F46E5)
        : isGold
            ? const Color(0xFFA16207)
            : isSilver
                ? const Color(0xFF334155)
                : const Color(0xFFB45309);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
      child: Text(
        tierLabel,
        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }

  void _openAdjustPointsDialog(Map<String, dynamic> customer) {
    bool isCredit = true;
    final ptsCtrl = TextEditingController();
    final reasonCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Adjust Points • ${customer['name']}',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(LucideIcons.x, size: 17),
                            onPressed: () => Navigator.of(dialogCtx).pop(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('Credit (+)', style: TextStyle(fontWeight: FontWeight.w700)),
                              selected: isCredit,
                              selectedColor: const Color(0xFFDCFCE7),
                              onSelected: (_) => setModalState(() => isCredit = true),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('Debit (-)', style: TextStyle(fontWeight: FontWeight.w700)),
                              selected: !isCredit,
                              selectedColor: const Color(0xFFFEE2E2),
                              onSelected: (_) => setModalState(() => isCredit = false),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _fieldLabel('POINTS AMOUNT *'),
                      TextField(
                        controller: ptsCtrl,
                        keyboardType: TextInputType.number,
                        decoration: _fieldDecoration(hint: 'e.g. 100'),
                      ),
                      const SizedBox(height: 12),
                      _fieldLabel('REFERENCE / REASON'),
                      TextField(
                        controller: reasonCtrl,
                        decoration: _fieldDecoration(hint: 'Manual merchant adjustment'),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final deltaAbs = int.tryParse(ptsCtrl.text.trim()) ?? 0;
                            if (deltaAbs <= 0) {
                              AppSnackbar.show(context, 'Enter a valid positive points amount.', type: SnackType.info);
                              return;
                            }
                            final delta = isCredit ? deltaAbs : -deltaAbs;
                            final currentPts = (customer['points'] as int?) ?? 0;
                            final nextPts = (currentPts + delta).clamp(0, 9999999999);
                            final now = DateTime.now();
                            final dt =
                                '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}, ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';

                            setState(() {
                              customer['points'] = nextPts;
                              _auditLogs.insert(0, {
                                'dateTime': dt,
                                'customer': customer['name'],
                                'type': isCredit ? 'EARNED' : 'REDEEMED',
                                'isPositive': isCredit,
                                'delta': delta,
                                'balanceAfter': '$nextPts pts',
                                'reference': reasonCtrl.text.trim().isEmpty
                                    ? 'Manual merchant adjustment'
                                    : reasonCtrl.text.trim(),
                              });
                            });
                            Navigator.of(dialogCtx).pop();
                            AppSnackbar.show(
                              context,
                              'Adjusted ${delta > 0 ? '+$delta' : '$delta'} pts for ${customer['name']}.',
                              type: SnackType.success,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14532D),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Apply Points Adjustment', style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ─── TAB 5: TRANSACTION AUDIT TRAIL ──────────────────────────────────────
  Widget _buildAuditTrailTab(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 14 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(LucideIcons.layers, size: 17, color: Color(0xFF15803D)),
                      SizedBox(width: 8),
                      Text(
                        'Loyalty Transactions Audit Log',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Detailed history of points earned from invoices, redeemed discounts, and manual merchant credits/debits.',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                  ),
                ],
              ),
              OutlinedButton.icon(
                onPressed: () {
                  setState(() {});
                  AppSnackbar.show(context, 'Audit log refreshed.', type: SnackType.info);
                },
                icon: const Icon(LucideIcons.refreshCw, size: 13),
                label: const Text('Refresh Log', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF0F172A),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (!isMobile)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: const BoxDecoration(
                color: Color(0xFFF8FAFC),
                border: Border(
                  top: BorderSide(color: Color(0xFFE2E8F0)),
                  bottom: BorderSide(color: Color(0xFFE2E8F0)),
                ),
              ),
              child: const Row(
                children: [
                  Expanded(flex: 2, child: Text('DATE & TIME', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('CUSTOMER', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 1, child: Text('TYPE', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('POINTS DELTA', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 1, child: Text('BALANCE AFTER', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('REFERENCE / REASON', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: Color(0xFF64748B)))),
                ],
              ),
            ),
          ..._auditLogs.map((log) {
            final isPos = log['isPositive'] == true;
            final delta = (log['delta'] as int?) ?? 0;
            final deltaText = '${delta > 0 ? '+$delta' : '$delta'} pts';
            if (isMobile) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${log['customer']}',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                        ),
                        Text(
                          deltaText,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: isPos ? const Color(0xFF15803D) : const Color(0xFFDC2626),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${log['dateTime']}', style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                        Text('${log['reference']}', style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                      ],
                    ),
                  ],
                ),
              );
            }
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
              ),
              child: Row(
                children: [
                  Expanded(flex: 2, child: Text('${log['dateTime']}', style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('${log['customer']}', style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)))),
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isPos ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${log['type']}',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: isPos ? const Color(0xFF15803D) : const Color(0xFFB91C1C),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      deltaText,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: isPos ? const Color(0xFF15803D) : const Color(0xFFDC2626),
                      ),
                    ),
                  ),
                  Expanded(flex: 1, child: Text('${log['balanceAfter']}', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)))),
                  Expanded(flex: 2, child: Text('${log['reference']}', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)))),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // ─── TAB 6: RECEIPT & DISPLAY ────────────────────────────────────────────
  Widget _buildReceiptDisplayTab(bool isMobile) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 660),
      child: Container(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(LucideIcons.settings, size: 18, color: Color(0xFF475569)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Thermal Receipt & Notification Customization',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _receiptToggleTile(
              title: 'Print Customer Points Balance on Receipts',
              subtitle: 'Displays total available reward points on printed POS & Billing receipts.',
              value: _printBalanceOnReceipt,
              onChanged: (v) => setState(() => _printBalanceOnReceipt = v),
            ),
            const SizedBox(height: 12),
            _receiptToggleTile(
              title: 'Print Points Earned on this Invoice',
              subtitle: 'Highlights the exact reward points gained from the current purchase.',
              value: _printEarnedOnInvoice,
              onChanged: (v) => setState(() => _printEarnedOnInvoice = v),
            ),
            const SizedBox(height: 12),
            _receiptToggleTile(
              title: 'SMS / WhatsApp Points Update Alerts',
              subtitle: 'Send automatic notification to customer when points are earned or redeemed.',
              value: _smsWhatsAppAlerts,
              onChanged: (v) => setState(() => _smsWhatsAppAlerts = v),
            ),
          ],
        ),
      ),
    );
  }

  Widget _receiptToggleTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return InkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            Checkbox(
              value: value,
              activeColor: const Color(0xFF15803D),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              onChanged: (v) => onChanged(v ?? false),
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiItem {
  final String title;
  final String value;
  final String subtitle;
  final Color subtitleColor;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;

  const _KpiItem({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.subtitleColor,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });
}
