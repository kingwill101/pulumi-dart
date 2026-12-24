// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// API contact information
class const ApiContactInformationResponse({
  /// The email address of the contact person/organization. MUST be in the format of an email address
  final pulumi.Input<String?>? email,

  /// The identifying name of the contact person/organization
  final pulumi.Input<String?>? name,

  /// The URL pointing to the contact information. MUST be in the format of a URL
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'name': ?name, 'url': ?url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
