// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailRoutingAddressesResult({
  /// The date and time the destination address has been created.
  required final pulumi.Input<String> created,

  /// The contact email address of the user.
  required final pulumi.Input<String> email,

  /// Destination address identifier.
  required final pulumi.Input<String> id,

  /// The date and time the destination address was last modified.
  required final pulumi.Input<String> modified,

  /// Destination address tag. (Deprecated, replaced by destination address identifier)
  required final pulumi.Input<String> tag,

  /// The date and time the destination address has been verified. Null means not verified yet.
  required final pulumi.Input<String> verified,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'created': created,
      'email': email,
      'id': id,
      'modified': modified,
      'tag': tag,
      'verified': verified,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modified: pulumi.decodeInput(map['modified'], pulumi.decodeString),
      tag: pulumi.decodeInput(map['tag'], pulumi.decodeString),
      verified: pulumi.decodeInput(map['verified'], pulumi.decodeString),
    );
  }
}
