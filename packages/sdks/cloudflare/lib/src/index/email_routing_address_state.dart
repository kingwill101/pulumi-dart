// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EmailRoutingAddress resources.
class const EmailRoutingAddressState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// The date and time the destination address has been created.
  final pulumi.Input<String?>? created,

  /// The contact email address of the user.
  final pulumi.Input<String?>? email,

  /// The date and time the destination address was last modified.
  final pulumi.Input<String?>? modified,

  /// Destination address status. Non-admin callers may only set verified addresses back to unverified; setting to verified requires admin privileges.
  /// Available values: "unverified", "verified".
  final pulumi.Input<String?>? status,

  /// Destination address tag. (Deprecated, replaced by destination address identifier)
  final pulumi.Input<String?>? tag,

  /// The date and time the destination address has been verified. Null means not verified yet.
  final pulumi.Input<String?>? verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'created': ?created,
      'email': ?email,
      'modified': ?modified,
      'status': ?status,
      'tag': ?tag,
      'verified': ?verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      modified: pulumi.decodeOptionalInput(
        map['modified'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      verified: pulumi.decodeOptionalInput(
        map['verified'],
        pulumi.decodeString,
      ),
    );
  }
}
