// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Includes name, email and optionally, phone number. User Information can't be null.
class const UserInfoResponse({
  /// Email of the user used by Datadog for contacting them if needed
  final pulumi.Input<String?>? emailAddress,

  /// Name of the user
  final pulumi.Input<String?>? name,

  /// Phone number of the user used by Datadog for contacting them if needed
  final pulumi.Input<String?>? phoneNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emailAddress': ?emailAddress,
      'name': ?name,
      'phoneNumber': ?phoneNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emailAddress: pulumi.decodeOptionalInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
