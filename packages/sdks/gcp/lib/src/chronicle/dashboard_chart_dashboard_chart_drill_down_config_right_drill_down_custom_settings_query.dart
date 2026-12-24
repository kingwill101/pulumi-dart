// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DashboardChartDashboardChartDrillDownConfigRightDrillDownCustomSettingsQuery({
  /// (Required)
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(query: pulumi.decodeInput(map['query'], pulumi.decodeString));
  }
}
