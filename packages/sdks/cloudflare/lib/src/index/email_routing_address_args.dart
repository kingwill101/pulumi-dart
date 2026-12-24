// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_email_routing_address_email_routing_address_args_doc}
/// The set of arguments for EmailRoutingAddress.
/// {@endtemplate}
/// {@macro pulumi_index_email_routing_address_email_routing_address_args_doc}
class const EmailRoutingAddressArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// The contact email address of the user.
  required final pulumi.Input<String> email,

  /// Destination address status. Non-admin callers may only set verified addresses back to unverified; setting to verified requires admin privileges.
  /// Available values: "unverified", "verified".
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'email': email,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
