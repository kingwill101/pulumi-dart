// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceGroupCostManagementExportExportDataOptions({
  /// The time frame for pulling data for the query. If custom, then a specific time period must be provided. Possible values include: `WeekToDate`, `MonthToDate`, `BillingMonthToDate`, `TheLast7Days`, `TheLastMonth`, `TheLastBillingMonth`, `Custom`.
  required final pulumi.Input<String> timeFrame,

  /// The type of the query. Possible values are `ActualCost`, `AmortizedCost` and `Usage`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timeFrame': timeFrame, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timeFrame: pulumi.decodeInput(map['timeFrame'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
