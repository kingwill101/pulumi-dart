// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An entry for an Access Control list.
class const SqlAclEntryResponseDatamigrationV1beta1({
  /// The time when this access control entry expires in [RFC 3339](https://tools.ietf.org/html/rfc3339) format, for example: `2012-11-15T16:19:00.094Z`.
  required final pulumi.Input<String> expireTime,

  /// A label to identify this entry.
  required final pulumi.Input<String> label,

  /// Input only. The time-to-leave of this access control entry.
  required final pulumi.Input<String> ttl,

  /// The allowlisted value for the access control list.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireTime': expireTime,
      'label': label,
      'ttl': ttl,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireTime: pulumi.decodeInput(map['expireTime'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      ttl: pulumi.decodeInput(map['ttl'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
