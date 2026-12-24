// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotSiteConfigAppServiceLogs({
  /// The amount of disk space to use for logs. Valid values are between `25` and `100`. Defaults to `35`.
  final pulumi.Input<int?>? diskQuotaMb,

  /// The retention period for logs in days. Valid values are between `0` and `99999`.(never delete).
  ///
  /// &gt; **Note:** This block is not supported on Consumption plans.
  final pulumi.Input<int?>? retentionPeriodDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskQuotaMb': ?diskQuotaMb,
      'retentionPeriodDays': ?retentionPeriodDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskQuotaMb: pulumi.decodeOptionalInput(
        map['diskQuotaMb'],
        pulumi.decodeInt,
      ),
      retentionPeriodDays: pulumi.decodeOptionalInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
