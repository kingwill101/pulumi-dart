// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistrationDnsSettingsGlueRecord({
  /// Required. Domain name of the host in Punycode format.
  required final pulumi.Input<String> hostName,

  /// List of IPv4 addresses corresponding to this host in the standard decimal format (e.g. 198.51.100.1).
  /// At least one of ipv4Address and ipv6Address must be set.
  final pulumi.Input<List<String>?>? ipv4Addresses,

  /// List of IPv4 addresses corresponding to this host in the standard decimal format (e.g. 198.51.100.1).
  /// At least one of ipv4Address and ipv6Address must be set.
  final pulumi.Input<List<String>?>? ipv6Addresses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'ipv4Addresses': ?ipv4Addresses,
      'ipv6Addresses': ?ipv6Addresses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      ipv4Addresses: pulumi.decodeOptionalInput(
        map['ipv4Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
