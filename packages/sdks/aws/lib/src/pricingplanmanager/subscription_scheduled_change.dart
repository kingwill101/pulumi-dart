// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionScheduledChange({
  /// Type of pending change. Valid values: `DOWNGRADE`, `CANCELLATION`.
  required final pulumi.Input<String> changeType,

  /// Date and time when the change takes effect.
  required final pulumi.Input<String> effectiveDate,

  /// Tier level for the subscription, such as `FREE`, `PRO`, `BUSINESS`, or `PREMIUM`. Upgrades take effect immediately. Downgrades are scheduled by AWS to take effect at the end of the current billing period: until then AWS keeps billing the old tier and this argument reflects the desired (scheduled) tier, with the pending change exposed in `scheduledChange`. Raising the tier again before the downgrade takes effect reverts the pending change.
  required final pulumi.Input<String> planTier,

  /// Usage level within the plan tier. Specify `DEFAULT` for the base configuration, or a higher level if the plan tier supports it. If omitted on an update, the usage level is reset to the plan tier's default.
  required final pulumi.Input<String> usageLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeType': changeType,
      'effectiveDate': effectiveDate,
      'planTier': planTier,
      'usageLevel': usageLevel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeType: pulumi.decodeInput(map['changeType'], pulumi.decodeString),
      effectiveDate: pulumi.decodeInput(
        map['effectiveDate'],
        pulumi.decodeString,
      ),
      planTier: pulumi.decodeInput(map['planTier'], pulumi.decodeString),
      usageLevel: pulumi.decodeInput(map['usageLevel'], pulumi.decodeString),
    );
  }
}
