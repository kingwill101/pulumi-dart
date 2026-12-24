// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AccessBridgeEndpoint describes a single advertised service endpoint.
class const AccessBridgeEndpointResponse({
  /// The fully qualified domain name used to describe the certificate name for the endpoint.
  required final pulumi.Input<String> fqdn,

  /// The IPv4 address associated with the endpoint.
  required final pulumi.Input<String> ipv4Address,

  /// The IPv6 address associated with the endpoint.
  required final pulumi.Input<String> ipv6Address,

  /// The name that identifies the type of endpoint (for example VIP or host).
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fqdn': fqdn,
      'ipv4Address': ipv4Address,
      'ipv6Address': ipv6Address,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      ipv4Address: pulumi.decodeInput(map['ipv4Address'], pulumi.decodeString),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
