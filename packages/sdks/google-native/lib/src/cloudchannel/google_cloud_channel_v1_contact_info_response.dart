// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contact information for a customer account.
class const GoogleCloudChannelV1ContactInfoResponse({
  /// The customer account contact's display name, formatted as a combination of the customer's first and last name.
  required final pulumi.Input<String> displayName,

  /// The customer account's contact email. Required for entitlements that create admin.google.com accounts, and serves as the customer's username for those accounts. Use this email to invite Team customers.
  required final pulumi.Input<String> email,

  /// The customer account contact's first name. Optional for Team customers.
  required final pulumi.Input<String> firstName,

  /// The customer account contact's last name. Optional for Team customers.
  required final pulumi.Input<String> lastName,

  /// The customer account's contact phone number.
  required final pulumi.Input<String> phone,

  /// Optional. The customer account contact's job title.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'phone': phone,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeInput(map['firstName'], pulumi.decodeString),
      lastName: pulumi.decodeInput(map['lastName'], pulumi.decodeString),
      phone: pulumi.decodeInput(map['phone'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
