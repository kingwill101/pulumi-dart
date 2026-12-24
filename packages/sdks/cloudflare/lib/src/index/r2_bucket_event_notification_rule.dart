// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const R2BucketEventNotificationRule({
  /// Array of R2 object actions that will trigger notifications.
  required final pulumi.Input<List<String>> actions,

  /// A description that can be used to identify the event notification rule after creation.
  final pulumi.Input<String?>? description,

  /// Notifications will be sent only for objects with this prefix.
  final pulumi.Input<String?>? prefix,

  /// Notifications will be sent only for objects with this suffix.
  final pulumi.Input<String?>? suffix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'description': ?description,
      'prefix': ?prefix,
      'suffix': ?suffix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      suffix: pulumi.decodeOptionalInput(map['suffix'], pulumi.decodeString),
    );
  }
}
