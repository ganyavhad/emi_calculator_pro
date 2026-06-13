import 'dart:math' as math;

import 'package:emi_calculator_pro/core/app_types.dart';
import 'package:emi_calculator_pro/models/loan_models.dart';

class LoanSolver {
  static LoanComputation? solve({
    required CalculatorMode mode,
    required double principal,
    required double annualRate,
    required int tenureMonths,
    required double knownEmi,
  }) {
    switch (mode) {
      case CalculatorMode.emi:
        return _build(
          principal: principal,
          annualRate: annualRate,
          months: tenureMonths,
        );
      case CalculatorMode.tenure:
        return _solveTenure(
          principal: principal,
          annualRate: annualRate,
          emi: knownEmi,
        );
      case CalculatorMode.rate:
        return _solveRate(
          principal: principal,
          months: tenureMonths,
          emi: knownEmi,
        );
    }
  }

  static LoanComputation? _build({
    required double principal,
    required double annualRate,
    required int months,
  }) {
    if (principal <= 0 || months <= 0) {
      return null;
    }
    final safePrincipal = principal.clamp(10000, 100000000).toDouble();
    final safeRate = annualRate.clamp(0, 36).toDouble();
    final safeMonths = months.clamp(1, 360);
    final monthlyRate = safeRate / 1200;
    final emi = calculateEmi(
      principal: safePrincipal,
      monthlyRate: monthlyRate,
      months: safeMonths,
    );
    final double totalPayable = emi * safeMonths;
    final double totalInterest = math
        .max(0.0, totalPayable - safePrincipal)
        .toDouble();
    final double interestRatio = totalPayable == 0
        ? 0
        : totalInterest / totalPayable * 100;
    return LoanComputation(
      principal: safePrincipal,
      annualRate: safeRate,
      months: safeMonths,
      emi: emi,
      totalPayable: totalPayable,
      totalInterest: totalInterest,
      interestRatio: interestRatio,
      principalRatio: 100.0 - interestRatio,
      schedule: buildSchedule(
        principal: safePrincipal,
        monthlyRate: monthlyRate,
        months: safeMonths,
        emi: emi,
      ),
    );
  }

  static LoanComputation? _solveTenure({
    required double principal,
    required double annualRate,
    required double emi,
  }) {
    if (principal <= 0 || emi <= 0) {
      return null;
    }
    final safePrincipal = principal.clamp(10000, 100000000).toDouble();
    final safeRate = annualRate.clamp(0, 36).toDouble();
    final safeEmi = emi.clamp(100, 100000000).toDouble();
    final monthlyRate = safeRate / 1200;
    int months;
    if (monthlyRate == 0) {
      months = (safePrincipal / safeEmi).ceil();
    } else {
      if (safeEmi <= safePrincipal * monthlyRate) {
        return null;
      }
      final rawMonths =
          math.log(safeEmi / (safeEmi - (safePrincipal * monthlyRate))) /
          math.log(1 + monthlyRate);
      months = rawMonths.ceil();
    }
    return _build(
      principal: safePrincipal,
      annualRate: safeRate,
      months: months,
    );
  }

  static LoanComputation? _solveRate({
    required double principal,
    required int months,
    required double emi,
  }) {
    if (principal <= 0 || months <= 0 || emi <= 0) {
      return null;
    }
    final safePrincipal = principal.clamp(10000, 100000000).toDouble();
    final safeMonths = months.clamp(1, 360);
    final safeEmi = emi.clamp(100, 100000000).toDouble();
    final minimumEmi = safePrincipal / safeMonths;
    if (safeEmi < minimumEmi) {
      return null;
    }
    double low = 0;
    double high = 0.5;
    for (var index = 0; index < 100; index++) {
      final mid = (low + high) / 2;
      final guess = calculateEmi(
        principal: safePrincipal,
        monthlyRate: mid,
        months: safeMonths,
      );
      if (guess > safeEmi) {
        high = mid;
      } else {
        low = mid;
      }
    }
    return _build(
      principal: safePrincipal,
      annualRate: ((low + high) / 2) * 1200,
      months: safeMonths,
    );
  }

  static double calculateEmi({
    required double principal,
    required double monthlyRate,
    required int months,
  }) {
    if (monthlyRate == 0) {
      return principal / months;
    }
    final factor = math.pow(1 + monthlyRate, months).toDouble();
    return principal * monthlyRate * factor / (factor - 1);
  }

  static List<AmortizationYear> buildSchedule({
    required double principal,
    required double monthlyRate,
    required int months,
    required double emi,
  }) {
    var balance = principal;
    final years = (months / 12).ceil();
    final schedule = <AmortizationYear>[];
    for (var year = 1; year <= years; year++) {
      var principalPaid = 0.0;
      var interestPaid = 0.0;
      final monthsThisYear = math.min(12, months - ((year - 1) * 12));
      for (var month = 0; month < monthsThisYear; month++) {
        final interest = balance * monthlyRate;
        final principalSlice = math.min(balance, emi - interest);
        balance = math.max(0, balance - principalSlice);
        principalPaid += principalSlice;
        interestPaid += interest;
      }
      schedule.add(
        AmortizationYear(
          year: year,
          principalPaid: principalPaid,
          interestPaid: interestPaid,
          balance: balance,
        ),
      );
    }
    return schedule;
  }

  static List<MonthlyEmi> buildMonthlySchedule({
    required double principal,
    required double monthlyRate,
    required int months,
    required double emi,
  }) {
    var balance = principal;
    final schedule = <MonthlyEmi>[];

    for (var month = 1; month <= months; month++) {
      final interest = balance * monthlyRate;
      final principalSlice = math.min(balance, emi - interest);
      balance = math.max(0, balance - principalSlice);

      schedule.add(
        MonthlyEmi(
          monthNumber: month,
          emi: emi,
          principalPaid: principalSlice,
          interestPaid: interest,
          balance: balance,
        ),
      );
    }
    return schedule;
  }

  static SimulationResult simulate({
    required LoanComputation result,
    double extraMonthly = 0,
    double annualPrepayment = 0,
    double lumpSum = 0,
    int? lumpSumMonth,
  }) {
    final monthlyRate = result.annualRate / 1200;
    var balance = result.principal;
    var monthCount = 0;
    var totalInterest = 0.0;
    while (balance > 1 && monthCount < 1200) {
      monthCount += 1;
      final interest = balance * monthlyRate;
      final payment = result.emi + extraMonthly;
      if (payment <= interest) {
        break;
      }
      var principalSlice = payment - interest;
      if (principalSlice > balance) {
        principalSlice = balance;
      }
      balance -= principalSlice;
      totalInterest += interest;
      if (lumpSumMonth != null && monthCount == lumpSumMonth) {
        balance = math.max(0, balance - lumpSum);
      }
      if (annualPrepayment > 0 && monthCount % 12 == 0) {
        balance = math.max(0, balance - annualPrepayment);
      }
    }
    return SimulationResult(months: monthCount, totalInterest: totalInterest);
  }
}
