// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An alert action. Only relevant for alerts.
class const PrometheusRuleGroupActionResponse({
  /// The resource id of the action group to use.
  final pulumi.Input<String?>? actionGroupId,

  /// The properties of an action group object.
  final pulumi.Input<Map<String, String>?>? actionProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupId': ?actionGroupId,
      'actionProperties': ?actionProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupId: pulumi.decodeOptionalInput(
        map['actionGroupId'],
        pulumi.decodeString,
      ),
      actionProperties: pulumi.decodeOptionalInput(
        map['actionProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
