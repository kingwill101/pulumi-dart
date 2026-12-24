// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginActionsConfig({
  /// The description of the operation performed by the action.
  required final pulumi.Input<String> description,

  /// The display name of the action.
  required final pulumi.Input<String> displayName,

  /// The id of the action.
  required final pulumi.Input<String> id,

  /// The trigger mode supported by the action.
  /// Possible values:
  /// TRIGGER_MODE_UNSPECIFIED
  /// API_HUB_ON_DEMAND_TRIGGER
  /// API_HUB_SCHEDULE_TRIGGER
  /// NON_API_HUB_MANAGED
  required final pulumi.Input<String> triggerMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'displayName': displayName,
      'id': id,
      'triggerMode': triggerMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      triggerMode: pulumi.decodeInput(map['triggerMode'], pulumi.decodeString),
    );
  }
}
