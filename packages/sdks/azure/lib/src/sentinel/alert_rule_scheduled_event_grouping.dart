// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleScheduledEventGrouping({
  /// The aggregation type of grouping the events. Possible values are `AlertPerResult` and `SingleAlert`.
  required final pulumi.Input<String> aggregationMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'aggregationMethod': aggregationMethod};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationMethod: pulumi.decodeInput(
        map['aggregationMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
