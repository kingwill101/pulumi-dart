import 'package:pulumi/pulumi.dart' as pulumi;

/// The time covered by a budget. Tracking of the amount will be reset based on the time grain.
///
/// Supported for CategoryType(s): Cost, ReservationUtilization.
///
/// Supported timeGrainTypes for **CategoryType: Cost**
///
/// - Monthly
/// - Quarterly
/// - Annually
/// - BillingMonth*
/// - BillingQuarter*
/// - BillingAnnual*
///
/// *only supported for Web Direct customers.
///
/// Supported timeGrainTypes for **CategoryType: ReservationUtilization**
/// - Last7Days
/// - Last30Days
///
/// Required for CategoryType(s): Cost, ReservationUtilization.
enum TimeGrainType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  monthly("Monthly"),
  quarterly("Quarterly"),
  annually("Annually"),
  billingMonth("BillingMonth"),
  billingQuarter("BillingQuarter"),
  billingAnnual("BillingAnnual"),
  last7Days("Last7Days"),
  last30Days("Last30Days");

  static TimeGrainType fromValue(String value) => switch (value) {
    "Monthly" => .monthly,
    "Quarterly" => .quarterly,
    "Annually" => .annually,
    "BillingMonth" => .billingMonth,
    "BillingQuarter" => .billingQuarter,
    "BillingAnnual" => .billingAnnual,
    "Last7Days" => .last7Days,
    "Last30Days" => .last30Days,
    _ => throw ArgumentError('Unknown TimeGrainType value: $value'),
  };
}
