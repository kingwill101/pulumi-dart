// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_alternative_name_server_config_response_dns_v1beta2.dart';
import 'policy_network_response_dns_v1beta2.dart';

/// Result data returned by getPolicy.
class const GetPolicyDnsV1beta2Result({
  /// Sets an alternative name server for the associated networks. When specified, all DNS queries are forwarded to a name server that you choose. Names such as .internal are not available when an alternative name server is specified.
  final PolicyAlternativeNameServerConfigResponseDnsV1beta2?
  alternativeNameServerConfig,

  /// A mutable string of at most 1024 characters associated with this resource for the user's convenience. Has no effect on the policy's function.
  final String? description,

  /// Allows networks bound to this policy to receive DNS queries sent by VMs or applications over VPN connections. When enabled, a virtual IP address is allocated from each of the subnetworks that are bound to this policy.
  final bool? enableInboundForwarding,

  /// Controls whether logging is enabled for the networks bound to this policy. Defaults to no logging if not set.
  final bool? enableLogging,
  final String? kind,

  /// User-assigned name for this policy.
  final String? name,

  /// List of network names specifying networks to which this policy is applied.
  final List<PolicyNetworkResponseDnsV1beta2>? networks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeNameServerConfig': ?alternativeNameServerConfig?.toMap(),
      'description': ?description,
      'enableInboundForwarding': ?enableInboundForwarding,
      'enableLogging': ?enableLogging,
      'kind': ?kind,
      'name': ?name,
      'networks': ?switch (networks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PolicyNetworkResponseDnsV1beta2,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeNameServerConfig: pulumi.decodeNullableObject(
        map['alternativeNameServerConfig'],
        PolicyAlternativeNameServerConfigResponseDnsV1beta2.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enableInboundForwarding: pulumi.decodeOptional(
        map['enableInboundForwarding'],
        pulumi.decodeBool,
      ),
      enableLogging: pulumi.decodeOptional(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptional(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          PolicyNetworkResponseDnsV1beta2.fromMap,
        ),
      ),
    );
  }
}
