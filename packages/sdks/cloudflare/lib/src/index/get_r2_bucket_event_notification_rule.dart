// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketEventNotificationRule({
  /// Array of R2 object actions that will trigger notifications.
  required final pulumi.Input<List<String>> actions,

  /// Timestamp when the rule was created.
  required final pulumi.Input<String> createdAt,

  /// A description that can be used to identify the event notification rule after creation.
  required final pulumi.Input<String> description,

  /// Notifications will be sent only for objects with this prefix.
  required final pulumi.Input<String> prefix,

  /// Rule ID.
  required final pulumi.Input<String> ruleId,

  /// Notifications will be sent only for objects with this suffix.
  required final pulumi.Input<String> suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'createdAt': createdAt,
      'description': description,
      'prefix': prefix,
      'ruleId': ruleId,
      'suffix': suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      prefix: pulumi.decodeInput(map['prefix'], pulumi.decodeString),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      suffix: pulumi.decodeInput(map['suffix'], pulumi.decodeString),
    );
  }
}
