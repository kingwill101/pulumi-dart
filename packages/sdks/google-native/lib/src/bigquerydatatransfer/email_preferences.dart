// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents preferences for sending email notifications for transfer run events.
class const EmailPreferences({
  /// If true, email notifications will be sent on transfer run failures.
  final pulumi.Input<bool?>? enableFailureEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enableFailureEmail': ?enableFailureEmail};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableFailureEmail: pulumi.decodeOptionalInput(
        map['enableFailureEmail'],
        pulumi.decodeBool,
      ),
    );
  }
}
