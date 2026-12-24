// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGroupEmailReceiver({
  /// The email address of this receiver.
  required final pulumi.Input<String> emailAddress,

  /// The name of the email receiver. Names must be unique (case-insensitive) across all receivers within an action group.
  required final pulumi.Input<String> name,

  /// Enables or disables the common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAddress': emailAddress,
      'name': name,
      'useCommonAlertSchema': ?useCommonAlertSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      useCommonAlertSchema: pulumi.decodeOptionalInput(
        map['useCommonAlertSchema'],
        pulumi.decodeBool,
      ),
    );
  }
}
