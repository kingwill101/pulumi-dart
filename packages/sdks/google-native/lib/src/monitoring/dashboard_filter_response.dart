// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A filter to reduce the amount of data charted in relevant widgets.
class const DashboardFilterResponse({
  /// The specified filter type
  required final pulumi.Input<String> filterType,

  /// The key for the label
  required final pulumi.Input<String> labelKey,

  /// A variable-length string value.
  required final pulumi.Input<String> stringValue,

  /// The placeholder text that can be referenced in a filter string or MQL query. If omitted, the dashboard filter will be applied to all relevant widgets in the dashboard.
  required final pulumi.Input<String> templateVariable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterType': filterType,
      'labelKey': labelKey,
      'stringValue': stringValue,
      'templateVariable': templateVariable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
      labelKey: pulumi.decodeInput(map['labelKey'], pulumi.decodeString),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
      templateVariable: pulumi.decodeInput(
        map['templateVariable'],
        pulumi.decodeString,
      ),
    );
  }
}
