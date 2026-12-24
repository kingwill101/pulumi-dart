// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGroupLogicAppReceiver({
  /// The callback url where HTTP request sent to.
  required final pulumi.Input<String> callbackUrl,

  /// Specifies the name of the Action Group.
  required final pulumi.Input<String> name,

  /// The Azure resource ID of the logic app.
  required final pulumi.Input<String> resourceId,

  /// Indicates whether to use common alert schema.
  required final pulumi.Input<bool> useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callbackUrl': callbackUrl,
      'name': name,
      'resourceId': resourceId,
      'useCommonAlertSchema': useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callbackUrl: pulumi.decodeInput(map['callbackUrl'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
