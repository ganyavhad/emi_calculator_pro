part of '../emi_planner_home.dart';

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppPalette.surface1,
      padding: const EdgeInsets.fromLTRB(26, 14, 26, 8),
      child: Row(
        children: const <Widget>[
          Text(
            '9:41',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: AppPalette.ink,
            ),
          ),
          Spacer(),
          Icon(
            Icons.signal_cellular_alt_rounded,
            size: 16,
            color: AppPalette.ink,
          ),
          SizedBox(width: 6),
          Icon(Icons.wifi_rounded, size: 15, color: AppPalette.ink),
          SizedBox(width: 6),
          Icon(Icons.battery_full_rounded, size: 18, color: AppPalette.ink),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.subtitle,
    required this.leading,
    required this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget leading;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppPalette.surface1,
      padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
      child: Row(
        children: <Widget>[
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: AppPalette.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppPalette.ink3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          trailing,
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: AppPalette.surface2,
        foregroundColor: AppPalette.ink2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        fixedSize: const Size.square(38),
      ),
      icon: Icon(icon, size: 18),
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 390.0;
        final frameWidth = math.min(390.0, maxWidth);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.8,
                  color: Color(0x59FFFFFF),
                ),
              ),
            ),
            Container(
              width: frameWidth,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppPalette.surface0,
                borderRadius: BorderRadius.circular(44),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0xA6000000),
                    blurRadius: 80,
                    offset: Offset(0, 32),
                  ),
                  BoxShadow(
                    color: Color(0x66000000),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: AspectRatio(aspectRatio: 390 / 844, child: child),
            ),
          ],
        );
      },
    );
  }
}

class _CardShell extends StatelessWidget {
  const _CardShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppPalette.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppPalette.border),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x1209101F),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _ModeBar extends StatelessWidget {
  const _ModeBar({required this.selected, required this.onSelected});

  final CalculatorMode selected;
  final ValueChanged<CalculatorMode> onSelected;

  @override
  Widget build(BuildContext context) {
    const labels = <CalculatorMode, String>{
      CalculatorMode.emi: 'EMI',
      CalculatorMode.tenure: 'Tenure',
      CalculatorMode.rate: 'Interest Rate',
    };
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppPalette.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppPalette.border),
      ),
      child: Row(
        children: labels.entries.map((entry) {
          final isSelected = entry.key == selected;
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1.5),
              child: FilledButton(
                key: Key('mode-${entry.key.name}'),
                onPressed: () => onSelected(entry.key),
                style: FilledButton.styleFrom(
                  backgroundColor: isSelected
                      ? AppPalette.blue
                      : Colors.transparent,
                  foregroundColor: isSelected ? Colors.white : AppPalette.ink3,
                  elevation: isSelected ? 3 : 0,
                  shadowColor: const Color(0x4D2558D9),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  entry.value,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.6,
          color: AppPalette.ink4,
        ),
      ),
    );
  }
}

class _FieldSection extends StatelessWidget {
  const _FieldSection({
    required this.label,
    required this.value,
    required this.child,
  });

  final String label;
  final String value;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: AppPalette.ink2,
              ),
            ),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppPalette.blue,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    super.key,
    required this.controller,
    this.prefix,
    this.onChanged,
  });

  final TextEditingController controller;
  final String? prefix;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        prefixText: prefix,
        prefixStyle: const TextStyle(color: AppPalette.ink3),
        filled: true,
        fillColor: AppPalette.surface2,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppPalette.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppPalette.blue, width: 1.5),
        ),
      ),
    );
  }
}

class _DualNumberField extends StatelessWidget {
  const _DualNumberField({
    required this.label,
    required this.controller,
    required this.fieldKey,
  });

  final String label;
  final TextEditingController controller;
  final Key fieldKey;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: AppPalette.ink2,
            ),
          ),
        ),
        _NumberField(key: fieldKey, controller: controller),
      ],
    );
  }
}

class _RangeLabels extends StatelessWidget {
  const _RangeLabels({required this.start, required this.end});

  final String start;
  final String end;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Text(
          start,
          style: const TextStyle(fontSize: 10, color: AppPalette.ink4),
        ),
        const Spacer(),
        Text(end, style: const TextStyle(fontSize: 10, color: AppPalette.ink4)),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.result});

  final LoanComputation result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[AppPalette.blueDark, AppPalette.blue],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'MONTHLY EMI',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.8,
              color: Color(0x99FFFFFF),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            indianCurrency(result.emi),
            key: const Key('emiValue'),
            style: const TextStyle(
              fontSize: 48,
              height: 1,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -1.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${result.tenureLabel} · ${result.annualRate.toStringAsFixed(2)}% p.a.',
            style: const TextStyle(fontSize: 12, color: Color(0xB3FFFFFF)),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _HeroPill(
                color: const Color(0xFF93C5FD),
                text: '${shortCurrency(result.principal)} principal',
              ),
              _HeroPill(
                color: const Color(0xFFFDBA74),
                text: '${shortCurrency(result.totalInterest)} interest',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontSize: 11, color: Colors.white)),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.result});

  final LoanComputation result;

  @override
  Widget build(BuildContext context) {
    final items = <_StatItemData>[
      _StatItemData(
        'Principal',
        indianCurrency(result.principal),
        AppPalette.blue,
      ),
      _StatItemData(
        'Total Interest',
        indianCurrency(result.totalInterest),
        AppPalette.amber,
      ),
      _StatItemData(
        'Total Payable',
        indianCurrency(result.totalPayable),
        AppPalette.ink,
      ),
      _StatItemData(
        'Interest Ratio',
        '${result.interestRatio.toStringAsFixed(1)}%',
        AppPalette.rose,
      ),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 9,
        mainAxisSpacing: 9,
        mainAxisExtent: 88,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppPalette.surface1,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppPalette.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                item.label.toUpperCase(),
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                  color: AppPalette.ink4,
                ),
              ),
              const Spacer(),
              Text(
                item.value,
                style: TextStyle(
                  fontSize: 19,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: item.color,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatItemData {
  const _StatItemData(this.label, this.value, this.color);

  final String label;
  final String value;
  final Color color;
}

class _ResultTabBar extends StatelessWidget {
  const _ResultTabBar({required this.selected, required this.onSelected});

  final ResultTab selected;
  final ValueChanged<ResultTab> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _ResultTabButton(
          label: 'SPLIT',
          selected: selected == ResultTab.split,
          onTap: () => onSelected(ResultTab.split),
        ),
        _ResultTabButton(
          label: 'SCHEDULE',
          selected: selected == ResultTab.schedule,
          onTap: () => onSelected(ResultTab.schedule),
        ),
      ],
    );
  }
}

class _ResultTabButton extends StatelessWidget {
  const _ResultTabButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected ? AppPalette.blue : AppPalette.border,
                width: selected ? 2 : 1,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.6,
              color: selected ? AppPalette.blue : AppPalette.ink4,
            ),
          ),
        ),
      ),
    );
  }
}

class _SplitView extends StatelessWidget {
  const _SplitView({required this.result});

  final LoanComputation result;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              CustomPaint(
                size: const Size.square(108),
                painter: _DonutPainter(result.interestRatio / 100),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    '${result.interestRatio.toStringAsFixed(0)}%',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppPalette.ink,
                    ),
                  ),
                  const Text(
                    'interest',
                    style: TextStyle(fontSize: 9, color: AppPalette.ink4),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _LegendRow(
                color: AppPalette.blue,
                label: 'Principal',
                value: '${result.principalRatio.toStringAsFixed(1)}%',
              ),
              const SizedBox(height: 10),
              _LegendRow(
                color: AppPalette.amber,
                label: 'Interest',
                value: '${result.interestRatio.toStringAsFixed(1)}%',
              ),
              const SizedBox(height: 12),
              _Badge(
                label: result.annualRate <= 7.5
                    ? 'Excellent Rate'
                    : result.annualRate <= 9
                    ? 'Good Rate'
                    : 'High Rate',
                backgroundColor: result.annualRate <= 7.5
                    ? AppPalette.emeraldTint
                    : result.annualRate <= 9
                    ? AppPalette.blueTint
                    : AppPalette.amberTint,
                textColor: result.annualRate <= 7.5
                    ? const Color(0xFF0B7A4D)
                    : result.annualRate <= 9
                    ? AppPalette.blueMid
                    : const Color(0xFF9A4F00),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter(this.interestRatio);

  final double interestRatio;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 11.0;
    final rect = Offset.zero & size;
    final trackPaint = Paint()
      ..color = AppPalette.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final interestPaint = Paint()
      ..color = AppPalette.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    final principalPaint = Paint()
      ..color = AppPalette.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect.deflate(10), 0, math.pi * 2, false, trackPaint);
    final interestSweep = math.pi * 2 * interestRatio;
    canvas.drawArc(
      rect.deflate(10),
      -math.pi / 2,
      interestSweep,
      false,
      interestPaint,
    );
    canvas.drawArc(
      rect.deflate(10),
      -math.pi / 2 + interestSweep,
      math.pi * 2 * (1 - interestRatio),
      false,
      principalPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.interestRatio != interestRatio;
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, color: AppPalette.ink2),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppPalette.ink,
          ),
        ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 0.4,
          color: textColor,
        ),
      ),
    );
  }
}

class _ScheduleView extends StatelessWidget {
  const _ScheduleView({
    required this.result,
    required this.canExpand,
    required this.expanded,
    required this.onToggle,
  });

  final LoanComputation result;
  final bool canExpand;
  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final monthlyRate = result.annualRate / 1200;
    final monthlySchedule = LoanSolver.buildMonthlySchedule(
      principal: result.principal,
      monthlyRate: monthlyRate,
      months: result.months,
      emi: result.emi,
    );

    final displayRows = expanded
        ? monthlySchedule
        : monthlySchedule.take(12).toList();
    final canExpandLocal = monthlySchedule.length > 12;

    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            color: AppPalette.surface2,
            borderRadius: BorderRadius.circular(6),
          ),
          child: const Row(
            children: <Widget>[
              Expanded(flex: 1, child: _HeadText('Mo')),
              Expanded(flex: 2, child: _HeadText('EMI')),
              Expanded(flex: 2, child: _HeadText('Principal')),
              Expanded(flex: 2, child: _HeadText('Interest')),
              Expanded(flex: 2, child: _HeadText('Balance')),
            ],
          ),
        ),
        const SizedBox(height: 3),
        for (final month in displayRows)
          GestureDetector(
            onTap: () =>
                _showMonthlyDetailsDialog(context, month, monthlySchedule),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppPalette.border)),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: Text(
                      '${month.monthNumber}',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: AppPalette.ink3,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      shortCurrency(month.emi),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppPalette.blue,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      shortCurrency(month.principalPaid),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppPalette.emerald,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      shortCurrency(month.interestPaid),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppPalette.amber,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      shortCurrency(month.balance),
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppPalette.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (canExpandLocal) ...<Widget>[
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: onToggle,
              style: TextButton.styleFrom(
                backgroundColor: AppPalette.surface2,
                foregroundColor: AppPalette.blue,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                expanded ? 'SHOW LESS ↑' : 'SHOW ALL MONTHS ↓',
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  void _showMonthlyDetailsDialog(
    BuildContext context,
    MonthlyEmi month,
    List<MonthlyEmi> monthlySchedule,
  ) {
    final paidMonths = monthlySchedule.take(month.monthNumber);
    final totalPrincipalPaid = paidMonths.fold<double>(
      0,
      (sum, item) => sum + item.principalPaid,
    );
    final totalInterestPaid = paidMonths.fold<double>(
      0,
      (sum, item) => sum + item.interestPaid,
    );
    final totalPaid = paidMonths.fold<double>(0, (sum, item) => sum + item.emi);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppPalette.surface1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Month ${month.monthNumber} Details',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: AppPalette.ink,
                ),
              ),
            ),
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.close_rounded,
                size: 20,
                color: AppPalette.ink3,
              ),
            ),
          ],
        ),
        titlePadding: const EdgeInsets.fromLTRB(20, 12, 8, 4),
        contentPadding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _DialogDetailRow(
              label: 'EMI Number',
              value: '${month.monthNumber}',
              color: AppPalette.blue,
            ),
            const SizedBox(height: 12),
            _DialogDetailRow(
              label: 'Total Principal Paid',
              value: indianCurrency(totalPrincipalPaid),
              color: AppPalette.emerald,
            ),
            const SizedBox(height: 12),
            _DialogDetailRow(
              label: 'Total Interest Paid',
              value: indianCurrency(totalInterestPaid),
              color: AppPalette.amber,
            ),
            const SizedBox(height: 12),
            _DialogDetailRow(
              label: 'Total Paid',
              value: indianCurrency(totalPaid),
              color: AppPalette.blue,
            ),
            const SizedBox(height: 12),
            _DialogDetailRow(
              label: 'Remaining Balance',
              value: indianCurrency(month.balance),
              color: AppPalette.ink,
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogDetailRow extends StatelessWidget {
  const _DialogDetailRow({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppPalette.ink2,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w900,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _HeadText extends StatelessWidget {
  const _HeadText(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.8,
        color: AppPalette.ink4,
      ),
    );
  }
}

class _BottomTabs extends StatelessWidget {
  const _BottomTabs({required this.selected, required this.onSelected});

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;

  @override
  Widget build(BuildContext context) {
    const items = <_BottomTabItemData>[
      _BottomTabItemData(
        AppTab.calculate,
        Icons.calculate_rounded,
        'Calculate',
      ),
      _BottomTabItemData(
        AppTab.compare,
        Icons.compare_arrows_rounded,
        'Compare',
      ),
      _BottomTabItemData(AppTab.insights, Icons.lightbulb_rounded, 'Insights'),
      _BottomTabItemData(AppTab.history, Icons.history_rounded, 'History'),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 18),
      decoration: const BoxDecoration(
        color: AppPalette.surface1,
        border: Border(top: BorderSide(color: AppPalette.border)),
      ),
      child: Row(
        children: items.map((item) {
          final isSelected = item.tab == selected;
          return Expanded(
            child: InkWell(
              key: Key('tab-${item.tab.name}'),
              onTap: () => onSelected(item.tab),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      item.icon,
                      size: 20,
                      color: isSelected ? AppPalette.blue : AppPalette.ink4,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.label.toUpperCase(),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.6,
                        color: isSelected ? AppPalette.blue : AppPalette.ink4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _BottomTabItemData {
  const _BottomTabItemData(this.tab, this.icon, this.label);

  final AppTab tab;
  final IconData icon;
  final String label;
}

class _AppDrawer extends StatelessWidget {
  const _AppDrawer({required this.selected, required this.onSelected});

  final AppTab selected;
  final ValueChanged<AppTab> onSelected;

  @override
  Widget build(BuildContext context) {
    const entries = <_DrawerEntry>[
      _DrawerEntry(AppTab.calculate, Icons.calculate_rounded, 'Calculator'),
      _DrawerEntry(AppTab.compare, Icons.balance_rounded, 'Compare Loans'),
      _DrawerEntry(
        AppTab.insights,
        Icons.lightbulb_rounded,
        'Advisor Insights',
      ),
      _DrawerEntry(AppTab.history, Icons.history_rounded, 'History'),
    ];
    return Drawer(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: const BoxDecoration(
          color: AppPalette.surface1,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(28),
            bottomRight: Radius.circular(28),
          ),
        ),
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 48, 22, 22),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[AppPalette.blueDark, AppPalette.blue],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'EMI Pro',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Smart loan planner',
                    style: TextStyle(fontSize: 11, color: Color(0x8CFFFFFF)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(10),
                children: entries.map((entry) {
                  final isSelected = entry.tab == selected;
                  return ListTile(
                    onTap: () => onSelected(entry.tab),
                    tileColor: isSelected ? AppPalette.blueTint : null,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppPalette.blueTint
                            : AppPalette.surface2,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        entry.icon,
                        size: 18,
                        color: isSelected ? AppPalette.blue : AppPalette.ink2,
                      ),
                    ),
                    title: Text(
                      entry.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: isSelected ? AppPalette.blue : AppPalette.ink,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerEntry {
  const _DrawerEntry(this.tab, this.icon, this.label);

  final AppTab tab;
  final IconData icon;
  final String label;
}

class _CompareHeroCard extends StatelessWidget {
  const _CompareHeroCard({required this.result});

  final LoanComputation result;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: <Color>[Color(0xFF0C1838), Color(0xFF244AA6)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'CURRENT PLAN',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.6,
              color: Color(0x99FFFFFF),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${indianCurrency(result.emi)} / month',
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${indianCurrency(result.principal)} · ${result.tenureLabel} · ${result.annualRate.toStringAsFixed(2)}%',
            style: const TextStyle(fontSize: 12, color: Color(0xCFFFFFFF)),
          ),
        ],
      ),
    );
  }
}

class _BenchmarkTile extends StatelessWidget {
  const _BenchmarkTile({required this.current, required this.benchmark});

  final LoanComputation current;
  final RateBenchmark benchmark;

  @override
  Widget build(BuildContext context) {
    final monthlyDelta = current.emi - benchmark.emi;
    final totalDelta = current.totalInterest - benchmark.totalInterest;
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppPalette.surface2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  benchmark.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppPalette.ink,
                  ),
                ),
              ),
              Text(
                '${benchmark.rate.toStringAsFixed(2)}%',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppPalette.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'EMI ${indianCurrency(benchmark.emi)} · interest ${shortCurrency(benchmark.totalInterest)}',
            style: const TextStyle(fontSize: 12, color: AppPalette.ink2),
          ),
          const SizedBox(height: 4),
          Text(
            monthlyDelta >= 0
                ? 'Saves ${indianCurrency(monthlyDelta)} each month and ${indianCurrency(math.max(0, totalDelta))} overall.'
                : 'Costs ${indianCurrency(monthlyDelta.abs())} more each month than the current plan.',
            style: const TextStyle(fontSize: 12, color: AppPalette.ink3),
          ),
        ],
      ),
    );
  }
}

class _TenureRow extends StatelessWidget {
  const _TenureRow({required this.option, required this.currentMonths});

  final TenureOption option;
  final int currentMonths;

  @override
  Widget build(BuildContext context) {
    final isCurrent = option.months == currentMonths;
    final isRecommended = option.months == 180;
    final badgeLabel = isCurrent
        ? 'Current'
        : isRecommended
        ? 'Advised'
        : option.months < currentMonths
        ? 'Saves interest'
        : 'Costlier';
    final badgeColor = isCurrent
        ? AppPalette.amberTint
        : isRecommended
        ? AppPalette.blueTint
        : option.months < currentMonths
        ? AppPalette.emeraldTint
        : AppPalette.roseTint;
    final badgeTextColor = isCurrent
        ? const Color(0xFF9A4F00)
        : isRecommended
        ? AppPalette.blueMid
        : option.months < currentMonths
        ? const Color(0xFF0B7A4D)
        : const Color(0xFFA02020);
    final backgroundColor = isRecommended
        ? AppPalette.blueTint
        : isCurrent
        ? AppPalette.amberTint
        : AppPalette.surface1;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${option.months ~/ 12} years${isRecommended
                      ? ' ★'
                      : isCurrent
                      ? ' (yours)'
                      : ''}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isRecommended || isCurrent
                        ? FontWeight.w800
                        : FontWeight.w600,
                    color: isRecommended
                        ? AppPalette.blueMid
                        : isCurrent
                        ? AppPalette.amber
                        : AppPalette.ink2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _Badge(
                label: badgeLabel,
                backgroundColor: badgeColor,
                textColor: badgeTextColor,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${indianCurrency(option.emi)} · ${shortCurrency(option.totalInterest)} interest',
            style: TextStyle(
              fontSize: 11,
              color: isRecommended
                  ? AppPalette.blue
                  : isCurrent
                  ? AppPalette.amber
                  : AppPalette.ink2,
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  const _HistoryTile({required this.entry, required this.onLoad});

  final HistoryEntry entry;
  final VoidCallback onLoad;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppPalette.surface2,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '${entry.mode.name.toUpperCase()} · ${formatDate(entry.createdAt)}',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              color: AppPalette.ink,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${indianCurrency(entry.result.principal)} · ${entry.result.tenureLabel} · ${entry.result.annualRate.toStringAsFixed(2)}% · EMI ${indianCurrency(entry.result.emi)}',
            style: const TextStyle(fontSize: 12, color: AppPalette.ink2),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onLoad,
              child: const Text('Load plan'),
            ),
          ),
        ],
      ),
    );
  }
}

class _InsightsBody extends StatelessWidget {
  const _InsightsBody({
    required this.result,
    required this.salaryController,
    required this.monthlyIncome,
    required this.onIncomeChanged,
  });

  final LoanComputation result;
  final TextEditingController salaryController;
  final double monthlyIncome;
  final VoidCallback onIncomeChanged;

  @override
  Widget build(BuildContext context) {
    final summary = AdvisorEngine.build(result, monthlyIncome: monthlyIncome);
    final benchmarks = AdvisorEngine.benchmarksFor(result);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        children: <Widget>[
          _InsightCard(
            icon: Icons.currency_rupee_rounded,
            iconColor: AppPalette.blue,
            iconBackground: AppPalette.blueTint,
            title: 'Your Monthly Income',
            subtitle: 'Used for affordability and FOIR checks',
            child: _NumberField(
              controller: salaryController,
              prefix: rupee,
              onChanged: (_) => onIncomeChanged(),
            ),
          ),
          const SizedBox(height: 12),
          _InsightCard(
            icon: Icons.analytics_rounded,
            iconColor: AppPalette.blue,
            iconBackground: AppPalette.blueTint,
            title: 'Affordability Check',
            subtitle: 'EMI-to-income stress test',
            badge: _Badge(
              label: summary.affordabilityRatio <= 30
                  ? 'Comfortable'
                  : summary.affordabilityRatio <= 50
                  ? 'Caution'
                  : 'Risk',
              backgroundColor: summary.affordabilityRatio <= 30
                  ? AppPalette.emeraldTint
                  : summary.affordabilityRatio <= 50
                  ? AppPalette.amberTint
                  : AppPalette.roseTint,
              textColor: summary.affordabilityRatio <= 30
                  ? const Color(0xFF0B7A4D)
                  : summary.affordabilityRatio <= 50
                  ? const Color(0xFF9A4F00)
                  : const Color(0xFFA02020),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _AffordabilityMeter(ratio: summary.affordabilityRatio),
                const SizedBox(height: 11),
                Text(
                  'Your EMI of ${indianCurrency(result.emi)} is ${summary.affordabilityRatio.toStringAsFixed(0)}% of your entered net income ${indianCurrency(monthlyIncome)}. Increasing the down payment by ${indianCurrency(200000)} lowers the EMI near ${indianCurrency(summary.downPaymentScenarioEmi)}.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.7,
                    color: AppPalette.ink2,
                  ),
                ),
                const SizedBox(height: 11),
                Row(
                  children: <Widget>[
                    _miniMetric(
                      '${summary.affordabilityRatio.toStringAsFixed(0)}%',
                      'Your ratio',
                      AppPalette.amber,
                    ),
                    const SizedBox(width: 8),
                    _miniMetric('≤30%', 'Ideal', AppPalette.emerald),
                    const SizedBox(width: 8),
                    _miniMetric('≥60%', 'Danger', AppPalette.rose),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _QuoteCard(summary: summary, result: result),
          const SizedBox(height: 12),
          _InsightCard(
            icon: Icons.account_balance_wallet_rounded,
            iconColor: AppPalette.amber,
            iconBackground: AppPalette.amberTint,
            title: 'True Cost of Loan',
            subtitle: 'What you actually pay over time',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'You repay ${indianCurrency(result.totalPayable)} on a ${indianCurrency(result.principal)} loan, which is ${summary.costMultiple.toStringAsFixed(2)}× the principal. Early years are interest-heavy, so prepayment has its highest leverage there.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.7,
                    color: AppPalette.ink2,
                  ),
                ),
                const SizedBox(height: 10),
                _ProgressBar(
                  label: 'Year 1–5',
                  value: summary.earlyInterestShare,
                  color: AppPalette.rose,
                ),
                const SizedBox(height: 7),
                _ProgressBar(
                  label: 'Year 6–15',
                  value: summary.middleInterestShare,
                  color: AppPalette.amber,
                ),
                const SizedBox(height: 7),
                _ProgressBar(
                  label: 'Year 16+',
                  value: summary.lateInterestShare,
                  color: AppPalette.emerald,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _InsightCard(
            icon: Icons.flash_on_rounded,
            iconColor: AppPalette.emerald,
            iconBackground: AppPalette.emeraldTint,
            title: 'Prepayment Impact',
            subtitle: 'Small moves, massive savings',
            badge: const _Badge(
              label: 'High Impact',
              backgroundColor: AppPalette.emeraldTint,
              textColor: Color(0xFF0B7A4D),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Prepaying in the first five years attacks the balance while the EMI is still mostly interest, which is why small changes compound hard.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.7,
                    color: AppPalette.ink2,
                  ),
                ),
                const SizedBox(height: 10),
                _ScenarioCard(
                  background: AppPalette.emeraldTint,
                  foreground: const Color(0xFF0B6B40),
                  icon: Icons.track_changes_rounded,
                  text:
                      'Prepay ${indianCurrency(100000)} in year 3 → save ${indianCurrency(summary.lumpSumInterestSaved)} and close ${summary.lumpSumYearsSaved.toStringAsFixed(1)} years early',
                ),
                const SizedBox(height: 8),
                _ScenarioCard(
                  background: AppPalette.blueTint,
                  foreground: AppPalette.blueMid,
                  icon: Icons.trending_up_rounded,
                  text:
                      'Pay ${indianCurrency(1000)} extra each month → save ${indianCurrency(summary.monthlyExtraInterestSaved)} and close ${summary.monthlyExtraYearsSaved.toStringAsFixed(1)} years early',
                ),
                const SizedBox(height: 8),
                _ScenarioCard(
                  background: AppPalette.goldTint,
                  foreground: const Color(0xFF7A5E00),
                  icon: Icons.savings_rounded,
                  text:
                      'Prepay ${indianCurrency(50000)} each year → save ${indianCurrency(summary.annualPrepayInterestSaved)} and reduce tenure by ${summary.annualPrepayYearsSaved.toStringAsFixed(1)} years',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          /*
          _InsightCard(
            icon: Icons.account_balance_rounded,
            iconColor: AppPalette.blue,
            iconBackground: AppPalette.blueTint,
            title: 'Rate Benchmark',
            subtitle: 'Compare your rate with current offers',
            child: Column(
              children: <Widget>[
                for (final benchmark in benchmarks)
                  _RateRow(current: result, benchmark: benchmark),
                const SizedBox(height: 10),
                Text(
                  'Moving to ${summary.bestBenchmark.rate.toStringAsFixed(2)}% can save about ${indianCurrency(summary.benchmarkMonthlySaving)}/month or ${indianCurrency(summary.benchmarkTotalSaving)} in interest over the full term.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.7,
                    color: AppPalette.ink2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          */
          _InsightCard(
            icon: Icons.schedule_rounded,
            iconColor: const Color(0xFF7A5E00),
            iconBackground: AppPalette.goldTint,
            title: 'Optimal Tenure Analysis',
            subtitle: 'Shorter vs longer tenure',
            child: Column(
              children: summary.tenureOptions
                  .map(
                    (option) => _TenureRow(
                      option: option,
                      currentMonths: result.months,
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 12),
          _InsightCard(
            icon: Icons.receipt_long_rounded,
            iconColor: AppPalette.emerald,
            iconBackground: AppPalette.emeraldTint,
            title: 'Tax Benefits (Home Loan)',
            subtitle: 'Indicative Indian tax deductions',
            child: Column(
              children: <Widget>[
                _TaxRow(
                  title: 'Sec 24(b) — Interest Deduction',
                  description:
                      'Year-one interest is roughly ${indianCurrency(summary.yearOneInterest)}. Self-occupied homes allow up to Rs2L yearly deduction.',
                  amount: 'Rs2L/yr',
                ),
                _TaxRow(
                  title: 'Sec 80C — Principal Repayment',
                  description:
                      'Year-one principal is roughly ${indianCurrency(summary.yearOnePrincipal)} and contributes toward the Rs1.5L 80C cap.',
                  amount: 'Rs1.5L/yr',
                ),
                const _TaxRow(
                  title: 'Sec 80EEA — First-time Buyer',
                  description:
                      'Eligible affordable housing buyers may claim up to Rs1.5L additional interest deduction.',
                  amount: 'Rs1.5L/yr',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _InsightCard(
            icon: Icons.apartment_rounded,
            iconColor: AppPalette.rose,
            iconBackground: AppPalette.roseTint,
            title: 'Loan Eligibility (FOIR)',
            subtitle: 'How lenders view repayment capacity',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'At your entered net income of ${indianCurrency(monthlyIncome)}, FOIR is ${summary.foir.toStringAsFixed(0)}%. Most lenders prefer 50–55% or less. Stronger credit scores can also compress the offered rate.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.7,
                    color: AppPalette.ink2,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    _miniMetric('750+', 'Target CIBIL', AppPalette.blue),
                    const SizedBox(width: 8),
                    _miniMetric('≤55%', 'Safe FOIR', AppPalette.emerald),
                    const SizedBox(width: 8),
                    _miniMetric('6×', 'Loan / income', AppPalette.amber),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniMetric(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: AppPalette.surface2,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: <Widget>[
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, color: AppPalette.ink3),
            ),
          ],
        ),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    required this.child,
    this.badge,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: AppPalette.ink,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppPalette.ink3,
                      ),
                    ),
                  ],
                ),
              ),
              ?badge,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _AffordabilityMeter extends StatelessWidget {
  const _AffordabilityMeter({required this.ratio});

  final double ratio;

  @override
  Widget build(BuildContext context) {
    final clamped = ratio.clamp(0, 100);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppPalette.surface2,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              const Text(
                'EMI / NET INCOME',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.6,
                  color: AppPalette.ink3,
                ),
              ),
              const Spacer(),
              Text(
                '${ratio.toStringAsFixed(0)}%',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: ratio <= 30
                      ? AppPalette.emerald
                      : ratio <= 50
                      ? AppPalette.amber
                      : AppPalette.rose,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 8,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final needleLeft =
                    (constraints.maxWidth - 16) * (clamped / 100);
                return Stack(
                  children: <Widget>[
                    Container(
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                        gradient: LinearGradient(
                          colors: <Color>[
                            AppPalette.emerald,
                            Color(0xFFA8D44A),
                            AppPalette.amber,
                            AppPalette.rose,
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: needleLeft,
                      top: -4,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppPalette.ink, width: 2),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          const Row(
            children: <Widget>[
              Text('0%', style: TextStyle(fontSize: 9, color: AppPalette.ink4)),
              Spacer(),
              Text(
                '≤30% Ideal',
                style: TextStyle(fontSize: 9, color: AppPalette.emerald),
              ),
              Spacer(),
              Text(
                'Stretched',
                style: TextStyle(fontSize: 9, color: AppPalette.amber),
              ),
              Spacer(),
              Text(
                '≥60% Risk',
                style: TextStyle(fontSize: 9, color: AppPalette.rose),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard({required this.summary, required this.result});

  final AdvisorSummary summary;
  final LoanComputation result;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: <Color>[AppPalette.blueDark, AppPalette.blueMid],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'ADVISOR RULE OF THUMB',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.6,
              color: Color(0x8CFFFFFF),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'At ${result.annualRate.toStringAsFixed(2)}% for ${result.tenureLabel}, every Rs1 lakh costs about ${indianCurrency(summary.perLakhEmi)} per month. Use that shortcut to sanity-check lender quotes before you inspect the full amortization.',
            style: const TextStyle(
              fontSize: 13,
              height: 1.7,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _QuoteChip(
                label: '${indianCurrency(summary.perLakhEmi)}/mo per Rs1L',
              ),
              _QuoteChip(label: 'At ${result.annualRate.toStringAsFixed(2)}%'),
              const _QuoteChip(label: 'Scales linearly'),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuoteChip extends StatelessWidget {
  const _QuoteChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, color: Colors.white),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                style: const TextStyle(fontSize: 11, color: AppPalette.ink2),
              ),
            ),
            Text(
              '${value.toStringAsFixed(0)}%',
              style: TextStyle(fontSize: 11, color: color),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: LinearProgressIndicator(
            minHeight: 5,
            value: value / 100,
            backgroundColor: AppPalette.surface2,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.background,
    required this.foreground,
    required this.icon,
    required this.text,
  });

  final Color background;
  final Color foreground;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, color: foreground),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 11.5, height: 1.65, color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

class _RateRow extends StatelessWidget {
  const _RateRow({required this.current, required this.benchmark});

  final LoanComputation current;
  final RateBenchmark benchmark;

  @override
  Widget build(BuildContext context) {
    final cheaper = benchmark.rate < current.annualRate;
    final same = benchmark.rate == current.annualRate;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppPalette.border)),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              benchmark.name,
              style: const TextStyle(fontSize: 12, color: AppPalette.ink2),
            ),
          ),
          Text(
            '${benchmark.rate.toStringAsFixed(2)}%',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: cheaper
                  ? AppPalette.emerald
                  : same
                  ? AppPalette.blue
                  : AppPalette.amber,
            ),
          ),
          const SizedBox(width: 8),
          _Badge(
            label: same
                ? 'Current'
                : cheaper
                ? 'Cheaper'
                : 'Higher',
            backgroundColor: same
                ? AppPalette.blueTint
                : cheaper
                ? AppPalette.emeraldTint
                : AppPalette.amberTint,
            textColor: same
                ? AppPalette.blueMid
                : cheaper
                ? const Color(0xFF0B7A4D)
                : const Color(0xFF9A4F00),
          ),
        ],
      ),
    );
  }
}

class _TaxRow extends StatelessWidget {
  const _TaxRow({
    required this.title,
    required this.description,
    required this.amount,
  });

  final String title;
  final String description;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppPalette.border)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(
              Icons.push_pin_rounded,
              size: 17,
              color: AppPalette.emerald,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    color: AppPalette.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.55,
                    color: AppPalette.ink3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppPalette.emerald,
            ),
          ),
        ],
      ),
    );
  }
}
