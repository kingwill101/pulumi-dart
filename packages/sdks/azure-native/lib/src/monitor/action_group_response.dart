// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A pointer to an Azure Action Group.
class const ActionGroupResponse({
  /// The resource ID of the Action Group. This cannot be null or empty.
  required final pulumi.Input<String> actionGroupId,

  /// the dictionary of custom properties to include with the post operation. These data are appended to the webhook payload.
  final pulumi.Input<Map<String, String>?>? webhookProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupId': actionGroupId,
      'webhookProperties': ?webhookProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupId: pulumi.decodeInput(
        map['actionGroupId'],
        pulumi.decodeString,
      ),
      webhookProperties: pulumi.decodeOptionalInput(
        map['webhookProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
