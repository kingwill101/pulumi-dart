// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetShareAclAccessPolicy({
  /// The time at which this Access Policy is valid until.
  required final pulumi.Input<String> expiry,

  /// The permissions which should be associated with this Shared Identifier. Possible value is combination of `r` (read), `w` (write), `d` (delete), and `l` (list).
  required final pulumi.Input<String> permissions,

  /// The time at which this Access Policy is valid from.
  required final pulumi.Input<String> start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiry': expiry,
      'permissions': permissions,
      'start': start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiry: pulumi.decodeInput(map['expiry'], pulumi.decodeString),
      permissions: pulumi.decodeInput(map['permissions'], pulumi.decodeString),
      start: pulumi.decodeInput(map['start'], pulumi.decodeString),
    );
  }
}
