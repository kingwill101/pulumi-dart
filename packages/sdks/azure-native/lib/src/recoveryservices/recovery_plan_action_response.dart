// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Recovery plan action details.
class const RecoveryPlanActionResponse({
  /// The action name.
  required final pulumi.Input<String> actionName,

  /// The custom details.
  required final pulumi.Input<dynamic> customDetails,

  /// The list of failover directions.
  required final pulumi.Input<List<String>> failoverDirections,

  /// The list of failover types.
  required final pulumi.Input<List<String>> failoverTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionName': actionName,
      'customDetails': customDetails,
      'failoverDirections': failoverDirections,
      'failoverTypes': failoverTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
      customDetails: pulumi.decodeInput(map['customDetails'], (value) => value),
      failoverDirections: pulumi.decodeInput(
        map['failoverDirections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failoverTypes: pulumi.decodeInput(
        map['failoverTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
