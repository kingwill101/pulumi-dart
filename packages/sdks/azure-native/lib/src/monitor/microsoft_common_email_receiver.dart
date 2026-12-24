// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An email receiver.
class MicrosoftCommonEmailReceiver {
  /// The email address of this receiver.
  final pulumi.Input<String> emailAddress;

  /// The name of the email receiver. Names must be unique across all receivers within an action group.
  final pulumi.Input<String> name;

  /// Indicates whether to use common alert schema.
  final pulumi.Input<bool?>? useCommonAlertSchema;

  /// Creates a new [MicrosoftCommonEmailReceiver].
  /// [emailAddress] The email address of this receiver.
  /// [name] The name of the email receiver. Names must be unique across all receivers within an action group.
  /// [useCommonAlertSchema] Indicates whether to use common alert schema.
  new({
    required this.emailAddress,
    required this.name,
    pulumi.Input<bool?>? useCommonAlertSchema,
  }) : useCommonAlertSchema =
           useCommonAlertSchema ?? pulumi.Input.fromValue(false);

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
