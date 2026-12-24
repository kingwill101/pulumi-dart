// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseInstanceSettingsIpConfigurationAuthorizedNetwork({
  /// The [RFC 3339](https://tools.ietf.org/html/rfc3339)
  /// formatted date time string indicating when this whitelist expires.
  final pulumi.Input<String?>? expirationTime,

  /// A name for this whitelist entry.
  final pulumi.Input<String?>? name,

  /// A CIDR notation IPv4 or IPv6 address that is allowed to
  /// access this instance. Must be set even if other two attributes are not for
  /// the whitelist to become active.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expirationTime': ?expirationTime,
      'name': ?name,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expirationTime: pulumi.decodeOptionalInput(
        map['expirationTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
