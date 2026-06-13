import 'dart:math' as math;

import 'package:emi_calculator_pro/core/app_types.dart';
import 'package:emi_calculator_pro/core/formatters.dart';
import 'package:emi_calculator_pro/models/loan_models.dart';
import 'package:emi_calculator_pro/services/advisor_engine.dart';
import 'package:emi_calculator_pro/services/loan_solver.dart';
import 'package:emi_calculator_pro/theme/app_palette.dart';
import 'package:flutter/material.dart';

part 'widgets/emi_planner_home_widgets.dart';

class EmiPlannerHome extends StatefulWidget {
  const EmiPlannerHome({super.key});

  @override
  State<EmiPlannerHome> createState() => _EmiPlannerHomeState();
}

class _EmiPlannerHomeState extends State<EmiPlannerHome> {
  final TextEditingController _principalController = TextEditingController(
    text: '1000000',
  );
  final TextEditingController _rateController = TextEditingController(
    text: '8.5',
  );
  final TextEditingController _yearsController = TextEditingController(
    text: '20',
  );
  final TextEditingController _monthsController = TextEditingController(
    text: '0',
  );
  final TextEditingController _knownEmiController = TextEditingController(
    text: '8678',
  );
  final TextEditingController _salaryController = TextEditingController(
    text: '20000',
  );

  CalculatorMode _mode = CalculatorMode.emi;
  AppTab _tab = AppTab.calculate;
  ResultTab _resultTab = ResultTab.split;
  bool _showAllSchedule = false;
  LoanComputation? _result;
  final List<HistoryEntry> _history = <HistoryEntry>[];

  @override
  void initState() {
    super.initState();
    _recompute(addToHistory: false);
  }

  @override
  void dispose() {
    _principalController.dispose();
    _rateController.dispose();
    _yearsController.dispose();
    _monthsController.dispose();
    _knownEmiController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    return Scaffold(
      drawer: _AppDrawer(
        selected: _tab,
        onSelected: (tab) {
          Navigator.of(context).pop();
          setState(() {
            _tab = tab;
          });
        },
      ),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-0.8, -0.5),
              radius: 1.4,
              colors: <Color>[Color(0x332558D9), AppPalette.shell],
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: _PhoneFrame(
                label: _tab == AppTab.insights
                    ? 'Financial Advisor Insights'
                    : 'EMI Calculator',
                child: _tab == AppTab.insights
                    ? _buildInsightsScreen(result)
                    : _buildCalculatorScreen(context, result),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalculatorScreen(BuildContext context, LoanComputation? result) {
    return Column(
      children: <Widget>[
        const _StatusBar(),
        _TopBar(
          title: _titleForTab(_tab),
          subtitle: _subtitleForTab(result),
          leading: Builder(
            builder: (innerContext) {
              return _RoundIconButton(
                icon: Icons.menu_rounded,
                onPressed: () => Scaffold.of(innerContext).openDrawer(),
              );
            },
          ),
          trailing: _RoundIconButton(
            icon: _tab == AppTab.history
                ? Icons.calculate_rounded
                : Icons.insights_rounded,
            onPressed: () {
              setState(() {
                _tab = _tab == AppTab.history
                    ? AppTab.calculate
                    : AppTab.history;
              });
            },
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _tab.index,
            children: <Widget>[
              _buildCalculatorBody(result),
              _buildCompareBody(result),
              _buildInsightsPreview(result),
              _buildHistoryBody(),
            ],
          ),
        ),
        _BottomTabs(
          selected: _tab,
          onSelected: (tab) {
            setState(() {
              _tab = tab;
            });
          },
        ),
      ],
    );
  }

  Widget _buildCalculatorBody(LoanComputation? result) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _ModeBar(
            selected: _mode,
            onSelected: (mode) {
              setState(() {
                _mode = mode;
                _resultTab = ResultTab.split;
                _showAllSchedule = false;
              });
            },
          ),
          const SizedBox(height: 14),
          _CardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _Eyebrow('Loan Details'),
                _buildPrincipalField(context),
                const SizedBox(height: 16),
                if (_mode != CalculatorMode.rate) ...<Widget>[
                  _buildRateField(context),
                  const SizedBox(height: 16),
                ],
                if (_mode != CalculatorMode.tenure) ...<Widget>[
                  _buildTenureField(context),
                  const SizedBox(height: 16),
                ],
                if (_mode != CalculatorMode.emi) ...<Widget>[
                  _buildKnownEmiField(),
                  const SizedBox(height: 16),
                ],
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    key: const Key('calculateButton'),
                    onPressed: _recompute,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppPalette.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'CALCULATE',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (result != null) ...<Widget>[
            const SizedBox(height: 14),
            _HeroCard(result: result),
            const SizedBox(height: 14),
            _StatsGrid(result: result),
            const SizedBox(height: 14),
            _CardShell(
              child: Column(
                children: <Widget>[
                  _ResultTabBar(
                    selected: _resultTab,
                    onSelected: (tab) {
                      setState(() {
                        _resultTab = tab;
                      });
                    },
                  ),
                  const SizedBox(height: 14),
                  if (_resultTab == ResultTab.split)
                    _SplitView(result: result)
                  else
                    _ScheduleView(
                      rows: _showAllSchedule
                          ? result.schedule
                          : result.schedule.take(4).toList(),
                      canExpand: result.schedule.length > 4,
                      expanded: _showAllSchedule,
                      onToggle: () {
                        setState(() {
                          _showAllSchedule = !_showAllSchedule;
                        });
                      },
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCompareBody(LoanComputation? result) {
    if (result == null) {
      return const SizedBox.shrink();
    }
    final benchmarks = AdvisorEngine.benchmarksFor(result);
    final tenureOptions = AdvisorEngine.tenureOptionsFor(result);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _CompareHeroCard(result: result),
          const SizedBox(height: 12),
          _CardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _Eyebrow('Market Snapshot'),
                for (final benchmark in benchmarks)
                  _BenchmarkTile(current: result, benchmark: benchmark),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _CardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _Eyebrow('Tenure Options'),
                const SizedBox(height: 8),
                for (final option in tenureOptions)
                  _TenureRow(option: option, currentMonths: result.months),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightsPreview(LoanComputation? result) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: _CardShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const _Eyebrow('Advisor Preview'),
            Text(
              result == null
                  ? 'Run a calculation to generate affordability, tenure, prepayment, rate benchmark, and tax insights.'
                  : 'This plan carries ${result.interestRatio.toStringAsFixed(1)}% interest share across ${result.tenureLabel}. Open the insights screen for the full advisor view derived from the current calculation.',
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.7,
                color: AppPalette.ink2,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  setState(() {
                    _tab = AppTab.insights;
                  });
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppPalette.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('OPEN INSIGHTS'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: _CardShell(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'History',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: AppPalette.ink,
              ),
            ),
            const SizedBox(height: 12),
            if (_history.isEmpty)
              const Text(
                'Run a calculation to build history for recent plans.',
                style: TextStyle(fontSize: 12.5, color: AppPalette.ink3),
              )
            else
              for (final item in _history.reversed.take(8))
                _HistoryTile(
                  entry: item,
                  onLoad: () {
                    setState(() {
                      _mode = item.mode;
                      _principalController.text = item.result.principal
                          .round()
                          .toString();
                      _rateController.text = item.result.annualRate
                          .toStringAsFixed(2);
                      _knownEmiController.text = item.result.emi
                          .round()
                          .toString();
                      _yearsController.text = (item.result.months ~/ 12)
                          .toString();
                      _monthsController.text = (item.result.months % 12)
                          .toString();
                      _result = item.result;
                      _tab = AppTab.calculate;
                    });
                  },
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsightsScreen(LoanComputation? result) {
    final monthlyIncome = _readDouble(_salaryController.text, fallback: 20000);
    return Column(
      children: <Widget>[
        const _StatusBar(),
        _TopBar(
          title: 'Advisor Insights',
          subtitle: result == null
              ? 'Live loan diagnostics'
              : '${shortCurrency(result.principal)} · ${result.annualRate.toStringAsFixed(2)}% · ${result.tenureLabel} · EMI ${indianCurrency(result.emi)}/mo',
          leading: _RoundIconButton(
            icon: Icons.chevron_left_rounded,
            onPressed: () {
              setState(() {
                _tab = AppTab.calculate;
              });
            },
          ),
          trailing: const _RoundIconButton(
            icon: Icons.share_outlined,
            onPressed: null,
          ),
        ),
        Expanded(
          child: result == null
              ? const SizedBox.shrink()
              : _InsightsBody(
                  result: result,
                  salaryController: _salaryController,
                  monthlyIncome: monthlyIncome,
                  onIncomeChanged: () {
                    setState(() {});
                  },
                ),
        ),
        _BottomTabs(
          selected: AppTab.insights,
          onSelected: (tab) {
            setState(() {
              _tab = tab;
            });
          },
        ),
      ],
    );
  }

  Widget _buildPrincipalField(BuildContext context) {
    final principal = _readDouble(_principalController.text, fallback: 1000000);
    return _FieldSection(
      label: 'Loan Amount',
      value: indianCurrency(principal),
      child: Column(
        children: <Widget>[
          _NumberField(
            key: const Key('principalInput'),
            controller: _principalController,
            prefix: rupee,
          ),
          SliderTheme(
            data: _sliderTheme(context),
            child: Slider(
              value: principal.clamp(10000, 100000000),
              min: 10000,
              max: 100000000,
              divisions: 9999,
              onChanged: (value) {
                setState(() {
                  _principalController.text = value.round().toString();
                });
              },
            ),
          ),
          const _RangeLabels(start: 'Rs10K', end: 'Rs10Cr'),
        ],
      ),
    );
  }

  Widget _buildRateField(BuildContext context) {
    final rate = _readDouble(_rateController.text, fallback: 8.5);
    return _FieldSection(
      label: 'Interest Rate (p.a.)',
      value: '${rate.toStringAsFixed(1)}%',
      child: Column(
        children: <Widget>[
          _NumberField(
            key: const Key('rateInput'),
            controller: _rateController,
            prefix: '%',
          ),
          SliderTheme(
            data: _sliderTheme(context),
            child: Slider(
              value: rate.clamp(0.1, 36),
              min: 0.1,
              max: 36,
              divisions: 359,
              onChanged: (value) {
                setState(() {
                  _rateController.text = value.toStringAsFixed(1);
                });
              },
            ),
          ),
          const _RangeLabels(start: '0.1%', end: '36%'),
        ],
      ),
    );
  }

  Widget _buildTenureField(BuildContext context) {
    final years = _readInt(_yearsController.text, fallback: 20).clamp(0, 30);
    final months = _readInt(_monthsController.text, fallback: 0).clamp(0, 11);
    final totalMonths = math.max(1, years * 12 + months);
    return _FieldSection(
      label: 'Loan Tenure',
      value: '${(totalMonths / 12).toStringAsFixed(1)} yrs',
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: _DualNumberField(
                  label: 'Years',
                  controller: _yearsController,
                  fieldKey: const Key('yearsInput'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _DualNumberField(
                  label: 'Months',
                  controller: _monthsController,
                  fieldKey: const Key('monthsInput'),
                ),
              ),
            ],
          ),
          SliderTheme(
            data: _sliderTheme(context),
            child: Slider(
              value: years.toDouble().clamp(1, 30),
              min: 1,
              max: 30,
              divisions: 29,
              onChanged: (value) {
                setState(() {
                  _yearsController.text = value.round().toString();
                  _monthsController.text = '0';
                });
              },
            ),
          ),
          const _RangeLabels(start: '1 yr', end: '30 yrs'),
        ],
      ),
    );
  }

  Widget _buildKnownEmiField() {
    final knownEmi = _readDouble(_knownEmiController.text, fallback: 8678);
    return _FieldSection(
      label: 'Monthly EMI (known)',
      value: indianCurrency(knownEmi),
      child: _NumberField(
        key: const Key('knownEmiInput'),
        controller: _knownEmiController,
        prefix: rupee,
      ),
    );
  }

  SliderThemeData _sliderTheme(BuildContext context) {
    return SliderTheme.of(context).copyWith(
      activeTrackColor: AppPalette.blue,
      inactiveTrackColor: AppPalette.border,
      thumbColor: AppPalette.blue,
      overlayShape: SliderComponentShape.noOverlay,
      trackHeight: 3,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9),
    );
  }

  String _titleForTab(AppTab tab) {
    switch (tab) {
      case AppTab.calculate:
        return 'EMI Calculator';
      case AppTab.compare:
        return 'Compare Loans';
      case AppTab.insights:
        return 'Advisor Preview';
      case AppTab.history:
        return 'History';
    }
  }

  String _subtitleForTab(LoanComputation? result) {
    switch (_tab) {
      case AppTab.calculate:
        return 'Smart loan planner';
      case AppTab.compare:
        return result == null
            ? 'Benchmark this loan'
            : '${result.tenureLabel} · ${result.annualRate.toStringAsFixed(2)}%';
      case AppTab.insights:
        return 'Calculated advisor signals';
      case AppTab.history:
        return '${_history.length} saved calculations';
    }
  }

  void _recompute({bool addToHistory = true}) {
    final principal = _readDouble(_principalController.text, fallback: 1000000);
    final annualRate = _readDouble(_rateController.text, fallback: 8.5);
    final years = _readInt(_yearsController.text, fallback: 20);
    final months = _readInt(_monthsController.text, fallback: 0).clamp(0, 11);
    final totalMonths = math.max(1, (years * 12) + months);
    final knownEmi = _readDouble(_knownEmiController.text, fallback: 8678);
    final result = LoanSolver.solve(
      mode: _mode,
      principal: principal,
      annualRate: annualRate,
      tenureMonths: totalMonths,
      knownEmi: knownEmi,
    );
    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to solve this loan setup. Adjust the EMI, rate, or tenure.',
          ),
        ),
      );
      return;
    }
    setState(() {
      _principalController.text = result.principal.round().toString();
      _rateController.text = result.annualRate.toStringAsFixed(2);
      _knownEmiController.text = result.emi.round().toString();
      _yearsController.text = (result.months ~/ 12).toString();
      _monthsController.text = (result.months % 12).toString();
      _result = result;
      _resultTab = ResultTab.split;
      _showAllSchedule = false;
      if (addToHistory) {
        _history.add(
          HistoryEntry(mode: _mode, result: result, createdAt: DateTime.now()),
        );
        if (_history.length > 10) {
          _history.removeAt(0);
        }
      }
    });
  }

  double _readDouble(String input, {required double fallback}) {
    return double.tryParse(input.replaceAll(',', '').trim()) ?? fallback;
  }

  int _readInt(String input, {required int fallback}) {
    return int.tryParse(input.trim()) ?? fallback;
  }
}
