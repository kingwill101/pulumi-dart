// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedZoneForwardingConfigNameServerTargetResponseDnsV1beta2({
  /// Forwarding path for this NameServerTarget. If unset or set to DEFAULT, Cloud DNS makes forwarding decisions based on IP address ranges; that is, RFC1918 addresses go to the VPC network, non-RFC1918 addresses go to the internet. When set to PRIVATE, Cloud DNS always sends queries through the VPC network for this target.
  required final pulumi.Input<String> forwardingPath,

  /// IPv4 address of a target name server.
  required final pulumi.Input<String> ipv4Address,

  /// IPv6 address of a target name server. Does not accept both fields (ipv4 & ipv6) being populated. Public preview as of November 2022.
  required final pulumi.Input<String> ipv6Address,
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forwardingPath': forwardingPath,
      'ipv4Address': ipv4Address,
      'ipv6Address': ipv6Address,
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forwardingPath: pulumi.decodeInput(
        map['forwardingPath'],
        pulumi.decodeString,
      ),
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
