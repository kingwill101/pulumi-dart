// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An alert action.
class const MetricAlertActionResponse({
  /// the id of the action group to use.
  final pulumi.Input<String?>? actionGroupId,

  /// This field allows specifying custom properties, which would be appended to the alert payload sent as input to the webhook.
  final pulumi.Input<Map<String, String>?>? webHookProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupId': ?actionGroupId,
      'webHookProperties': ?webHookProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupId: pulumi.decodeOptionalInput(
        map['actionGroupId'],
        pulumi.decodeString,
      ),
      webHookProperties: pulumi.decodeOptionalInput(
        map['webHookProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
