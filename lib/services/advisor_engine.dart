import 'dart:math' as math;

import 'package:emi_calculator_pro/core/app_types.dart';
import 'package:emi_calculator_pro/models/loan_models.dart';
import 'package:emi_calculator_pro/services/loan_solver.dart';

class AdvisorEngine {
  static AdvisorSummary build(
    LoanComputation result, {
    required double monthlyIncome,
  }) {
    final safeMonthlyIncome = monthlyIncome <= 0 ? 1.0 : monthlyIncome;
    final affordabilityRatio = result.emi / safeMonthlyIncome * 100;
    final downPaymentScenario = LoanSolver.solve(
      mode: CalculatorMode.emi,
      principal: math.max(10000, result.principal - 200000),
      annualRate: result.annualRate,
      tenureMonths: result.months,
      knownEmi: result.emi,
    );
    final perLakhEmi = result.emi / (result.principal / 100000);
    final costMultiple = result.totalPayable / result.principal;
    final earlyInterestShare = _interestShare(
      result.schedule.where((row) => row.year <= 5),
    );
    final middleInterestShare = _interestShare(
      result.schedule.where((row) => row.year > 5 && row.year <= 15),
    );
    final lateInterestShare = _interestShare(
      result.schedule.where((row) => row.year > 15),
    );

    final lumpSum = LoanSolver.simulate(
      result: result,
      lumpSum: 100000,
      lumpSumMonth: math.min(36, result.months),
    );
    final monthlyExtra = LoanSolver.simulate(
      result: result,
      extraMonthly: 1000,
    );
    final annualPrepay = LoanSolver.simulate(
      result: result,
      annualPrepayment: 50000,
    );
    final bestBenchmark = benchmarksFor(result).first;
    final tenureOptions = tenureOptionsFor(result);
    final firstYear = result.schedule.isEmpty
        ? const AmortizationYear(
            year: 1,
            principalPaid: 0,
            interestPaid: 0,
            balance: 0,
          )
        : result.schedule.first;
    return AdvisorSummary(
      affordabilityRatio: affordabilityRatio,
      downPaymentScenarioEmi: downPaymentScenario?.emi ?? result.emi,
      perLakhEmi: perLakhEmi,
      costMultiple: costMultiple,
      earlyInterestShare: earlyInterestShare,
      middleInterestShare: middleInterestShare,
      lateInterestShare: lateInterestShare,
      lumpSumInterestSaved: math.max(
        0,
        result.totalInterest - lumpSum.totalInterest,
      ),
      lumpSumYearsSaved: math.max(0, result.months - lumpSum.months) / 12,
      monthlyExtraInterestSaved: math.max(
        0,
        result.totalInterest - monthlyExtra.totalInterest,
      ),
      monthlyExtraYearsSaved:
          math.max(0, result.months - monthlyExtra.months) / 12,
      annualPrepayInterestSaved: math.max(
        0,
        result.totalInterest - annualPrepay.totalInterest,
      ),
      annualPrepayYearsSaved:
          math.max(0, result.months - annualPrepay.months) / 12,
      bestBenchmark: bestBenchmark,
      benchmarkMonthlySaving: math.max(0, result.emi - bestBenchmark.emi),
      benchmarkTotalSaving: math.max(
        0,
        result.totalInterest - bestBenchmark.totalInterest,
      ),
      tenureOptions: tenureOptions,
      yearOneInterest: firstYear.interestPaid,
      yearOnePrincipal: firstYear.principalPaid,
      foir: affordabilityRatio,
    );
  }

  static List<RateBenchmark> benchmarksFor(LoanComputation result) {
    const items = <Map<String, Object>>[
      <String, Object>{'name': 'SBI Home Loan', 'rate': 8.40},
      <String, Object>{'name': 'LIC Housing Finance', 'rate': 8.45},
      <String, Object>{'name': 'ICICI Bank', 'rate': 8.75},
      <String, Object>{'name': 'Kotak Mahindra', 'rate': 8.90},
    ];
    return items.map((item) {
      final computation = LoanSolver.solve(
        mode: CalculatorMode.emi,
        principal: result.principal,
        annualRate: item['rate']! as double,
        tenureMonths: result.months,
        knownEmi: result.emi,
      )!;
      return RateBenchmark(
        name: item['name']! as String,
        rate: item['rate']! as double,
        emi: computation.emi,
        totalInterest: computation.totalInterest,
      );
    }).toList()..sort((a, b) => a.rate.compareTo(b.rate));
  }

  static List<TenureOption> tenureOptionsFor(LoanComputation result) {
    final monthOptions = <int>{120, 180, result.months, 360}.toList()..sort();
    return monthOptions.map((months) {
      final computation = LoanSolver.solve(
        mode: CalculatorMode.emi,
        principal: result.principal,
        annualRate: result.annualRate,
        tenureMonths: months,
        knownEmi: result.emi,
      )!;
      return TenureOption(
        months: months,
        emi: computation.emi,
        totalInterest: computation.totalInterest,
      );
    }).toList();
  }

  static double _interestShare(Iterable<AmortizationYear> rows) {
    final materialized = rows.toList();
    if (materialized.isEmpty) {
      return 0;
    }
    final interest = materialized.fold<double>(
      0,
      (sum, row) => sum + row.interestPaid,
    );
    final principal = materialized.fold<double>(
      0,
      (sum, row) => sum + row.principalPaid,
    );
    final total = interest + principal;
    if (total == 0) {
      return 0;
    }
    return interest / total * 100;
  }
}
