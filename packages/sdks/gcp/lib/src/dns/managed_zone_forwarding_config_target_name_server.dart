// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneForwardingConfigTargetNameServer({
  /// Fully qualified domain name for the forwarding target.
  final pulumi.Input<String?>? domainName,

  /// Forwarding path for this TargetNameServer. If unset or `default`
  /// Cloud DNS will make forwarding decision based on address ranges,
  /// i.e. RFC1918 addresses go to the VPC, Non-RFC1918 addresses go
  /// to the Internet. When set to `private`, Cloud DNS will always
  /// send queries through VPC for this target.
  /// Possible values are: `default`, `private`.
  final pulumi.Input<String?>? forwardingPath,

  /// IPv4 address of a target name server.
  /// Does not accept both fields (ipv4 & ipv6) being populated.
  final pulumi.Input<String?>? ipv4Address,

  /// IPv6 address of a target name server.
  /// Does not accept both fields (ipv4 & ipv6) being populated.
  final pulumi.Input<String?>? ipv6Address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'forwardingPath': ?forwardingPath,
      'ipv4Address': ?ipv4Address,
      'ipv6Address': ?ipv6Address,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      forwardingPath: pulumi.decodeOptionalInput(
        map['forwardingPath'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeOptionalInput(
        map['ipv4Address'],
        pulumi.decodeString,
      ),
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
    );
  }
}
