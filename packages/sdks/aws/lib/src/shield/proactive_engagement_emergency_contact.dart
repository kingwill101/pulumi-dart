// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProactiveEngagementEmergencyContact({
  /// Additional notes regarding the contact.
  final pulumi.Input<String?>? contactNotes,

  /// A valid email address that will be used for this contact.
  required final pulumi.Input<String> emailAddress,

  /// A phone number, starting with `+` and up to 15 digits that will be used for this contact.
  final pulumi.Input<String?>? phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactNotes': ?contactNotes,
      'emailAddress': emailAddress,
      'phoneNumber': ?phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactNotes: pulumi.decodeOptionalInput(
        map['contactNotes'],
        pulumi.decodeString,
      ),
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
