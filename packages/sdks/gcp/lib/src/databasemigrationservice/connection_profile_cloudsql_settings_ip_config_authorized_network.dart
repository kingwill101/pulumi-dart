// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileCloudsqlSettingsIpConfigAuthorizedNetwork({
  /// The time when this access control entry expires in RFC 3339 format.
  final pulumi.Input<String?>? expireTime,

  /// A label to identify this entry.
  final pulumi.Input<String?>? label,

  /// Input only. The time-to-leave of this access control entry.
  final pulumi.Input<String?>? ttl,

  /// The allowlisted value for the access control list.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expireTime': ?expireTime,
      'label': ?label,
      'ttl': ?ttl,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
