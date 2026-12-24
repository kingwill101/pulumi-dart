// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPrometheusRuleGroupRuleAction({
  /// Specifies the resource id of the monitor action group.
  required final pulumi.Input<String> actionGroupId,

  /// Specifies the properties of an action group object.
  ///
  /// &gt; **Note:** `actionProperties` can only be configured for IcM Connector Action Groups for now. Other public features will be supported in the future.
  final pulumi.Input<Map<String, String>?>? actionProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupId': actionGroupId,
      'actionProperties': ?actionProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupId: pulumi.decodeInput(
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
