// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataCollectionRuleDataSourcePrometheusForwarderLabelIncludeFilter({
  /// The label of the filter. This label should be unique across all `labelIncludeFileter` block. Possible value is `microsoftMetricsIncludeLabel`.
  required final pulumi.Input<String> label,

  /// The value of the filter.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': label, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
