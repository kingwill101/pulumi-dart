// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActivityLogAlertAction({
  /// The ID of the Action Group can be sourced from the `azure.monitoring.ActionGroup` resource.
  required final pulumi.Input<String> actionGroupId,

  /// The map of custom string properties to include with the post operation. These data are appended to the webhook payload.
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
