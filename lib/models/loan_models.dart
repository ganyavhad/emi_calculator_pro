import 'package:emi_calculator_pro/core/app_types.dart';

class LoanComputation {
  const LoanComputation({
    required this.principal,
    required this.annualRate,
    required this.months,
    required this.emi,
    required this.totalPayable,
    required this.totalInterest,
    required this.interestRatio,
    required this.principalRatio,
    required this.schedule,
  });

  final double principal;
  final double annualRate;
  final int months;
  final double emi;
  final double totalPayable;
  final double totalInterest;
  final double interestRatio;
  final double principalRatio;
  final List<AmortizationYear> schedule;

  String get tenureLabel {
    final years = months ~/ 12;
    final remainder = months % 12;
    if (remainder == 0) {
      return '$years yr${years == 1 ? '' : 's'}';
    }
    if (years == 0) {
      return '$remainder mo';
    }
    return '$years yr $remainder mo';
  }
}

class AmortizationYear {
  const AmortizationYear({
    required this.year,
    required this.principalPaid,
    required this.interestPaid,
    required this.balance,
  });

  final int year;
  final double principalPaid;
  final double interestPaid;
  final double balance;
}

class MonthlyEmi {
  const MonthlyEmi({
    required this.monthNumber,
    required this.emi,
    required this.principalPaid,
    required this.interestPaid,
    required this.balance,
  });

  final int monthNumber;
  final double emi;
  final double principalPaid;
  final double interestPaid;
  final double balance;
}

class HistoryEntry {
  const HistoryEntry({
    required this.mode,
    required this.result,
    required this.createdAt,
  });

  final CalculatorMode mode;
  final LoanComputation result;
  final DateTime createdAt;
}

class RateBenchmark {
  const RateBenchmark({
    required this.name,
    required this.rate,
    required this.emi,
    required this.totalInterest,
  });

  final String name;
  final double rate;
  final double emi;
  final double totalInterest;
}

class TenureOption {
  const TenureOption({
    required this.months,
    required this.emi,
    required this.totalInterest,
  });

  final int months;
  final double emi;
  final double totalInterest;
}

class AdvisorSummary {
  const AdvisorSummary({
    required this.affordabilityRatio,
    required this.downPaymentScenarioEmi,
    required this.perLakhEmi,
    required this.costMultiple,
    required this.earlyInterestShare,
    required this.middleInterestShare,
    required this.lateInterestShare,
    required this.lumpSumInterestSaved,
    required this.lumpSumYearsSaved,
    required this.monthlyExtraInterestSaved,
    required this.monthlyExtraYearsSaved,
    required this.annualPrepayInterestSaved,
    required this.annualPrepayYearsSaved,
    required this.bestBenchmark,
    required this.benchmarkMonthlySaving,
    required this.benchmarkTotalSaving,
    required this.tenureOptions,
    required this.yearOneInterest,
    required this.yearOnePrincipal,
    required this.foir,
  });

  final double affordabilityRatio;
  final double downPaymentScenarioEmi;
  final double perLakhEmi;
  final double costMultiple;
  final double earlyInterestShare;
  final double middleInterestShare;
  final double lateInterestShare;
  final double lumpSumInterestSaved;
  final double lumpSumYearsSaved;
  final double monthlyExtraInterestSaved;
  final double monthlyExtraYearsSaved;
  final double annualPrepayInterestSaved;
  final double annualPrepayYearsSaved;
  final RateBenchmark bestBenchmark;
  final double benchmarkMonthlySaving;
  final double benchmarkTotalSaving;
  final List<TenureOption> tenureOptions;
  final double yearOneInterest;
  final double yearOnePrincipal;
  final double foir;
}

class SimulationResult {
  const SimulationResult({required this.months, required this.totalInterest});

  final int months;
  final double totalInterest;
}
