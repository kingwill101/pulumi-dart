import 'package:pulumi/pulumi.dart' as pulumi;

/// The time covered by a budget. Tracking of the amount will be reset based on the time grain. BillingMonth, BillingQuarter, and BillingAnnual are only supported by WD customers
enum TimeGrainType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  monthly("Monthly"),
  quarterly("Quarterly"),
  annually("Annually"),
  billingMonth("BillingMonth"),
  billingQuarter("BillingQuarter"),
  billingAnnual("BillingAnnual");

  static TimeGrainType fromValue(String value) => switch (value) {
    "Monthly" => .monthly,
    "Quarterly" => .quarterly,
    "Annually" => .annually,
    "BillingMonth" => .billingMonth,
    "BillingQuarter" => .billingQuarter,
    "BillingAnnual" => .billingAnnual,
    _ => throw ArgumentError('Unknown TimeGrainType value: $value'),
  };
}
