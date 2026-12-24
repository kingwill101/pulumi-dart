// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NamedLocationIp({
  /// List of IP address ranges in IPv4 CIDR format (e.g. `1.2.3.4/32`) or any allowable IPv6 format from IETF RFC596. Each CIDR prefix must be `/8` or larger.
  required final pulumi.Input<List<String>> ipRanges,

  /// Whether the named location is trusted. Defaults to `false`.
  final pulumi.Input<bool?>? trusted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipRanges': ipRanges, 'trusted': ?trusted};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRanges: pulumi.decodeInput(
        map['ipRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trusted: pulumi.decodeOptionalInput(map['trusted'], pulumi.decodeBool),
    );
  }
}
