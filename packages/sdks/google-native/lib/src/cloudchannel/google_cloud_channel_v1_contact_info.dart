// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contact information for a customer account.
class const GoogleCloudChannelV1ContactInfo({
  /// The customer account's contact email. Required for entitlements that create admin.google.com accounts, and serves as the customer's username for those accounts. Use this email to invite Team customers.
  final pulumi.Input<String?>? email,

  /// The customer account contact's first name. Optional for Team customers.
  final pulumi.Input<String?>? firstName,

  /// The customer account contact's last name. Optional for Team customers.
  final pulumi.Input<String?>? lastName,

  /// The customer account's contact phone number.
  final pulumi.Input<String?>? phone,

  /// Optional. The customer account contact's job title.
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'phone': ?phone,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      phone: pulumi.decodeOptionalInput(map['phone'], pulumi.decodeString),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
