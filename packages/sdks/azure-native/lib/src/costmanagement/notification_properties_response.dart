// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the scheduled action notification.
class const NotificationPropertiesResponse({
  /// Locale of the email.
  final pulumi.Input<String?>? language,

  /// Optional message to be added in the email. Length is limited to 250 characters.
  final pulumi.Input<String?>? message,

  /// Regional format used for formatting date/time and currency values in the email.
  final pulumi.Input<String?>? regionalFormat,

  /// Subject of the email. Length is limited to 70 characters.
  required final pulumi.Input<String> subject,

  /// Array of email addresses.
  required final pulumi.Input<List<String>> to,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'language': ?language,
      'message': ?message,
      'regionalFormat': ?regionalFormat,
      'subject': subject,
      'to': to,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      language: pulumi.decodeOptionalInput(
        map['language'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      regionalFormat: pulumi.decodeOptionalInput(
        map['regionalFormat'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeInput(map['subject'], pulumi.decodeString),
      to: pulumi.decodeInput(
        map['to'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
