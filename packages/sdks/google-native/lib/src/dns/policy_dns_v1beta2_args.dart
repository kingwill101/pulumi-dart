// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_alternative_name_server_config_dns_v1beta2.dart';
import 'policy_network_dns_v1beta2.dart';

/// {@template pulumi_dns_v1beta2_policy_dns_v1beta2_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_policy_dns_v1beta2_args_doc}
class const PolicyDnsV1beta2Args({
  /// Sets an alternative name server for the associated networks. When specified, all DNS queries are forwarded to a name server that you choose. Names such as .internal are not available when an alternative name server is specified.
  final pulumi.Input<PolicyAlternativeNameServerConfigDnsV1beta2?>?
  alternativeNameServerConfig,

  /// For mutating operation requests only. An optional identifier specified by the client. Must be unique for operation resources in the Operations collection.
  final pulumi.Input<String?>? clientOperationId,

  /// A mutable string of at most 1024 characters associated with this resource for the user's convenience. Has no effect on the policy's function.
  final pulumi.Input<String?>? description,

  /// Allows networks bound to this policy to receive DNS queries sent by VMs or applications over VPN connections. When enabled, a virtual IP address is allocated from each of the subnetworks that are bound to this policy.
  final pulumi.Input<bool?>? enableInboundForwarding,

  /// Controls whether logging is enabled for the networks bound to this policy. Defaults to no logging if not set.
  final pulumi.Input<bool?>? enableLogging,
  final pulumi.Input<String?>? kind,

  /// User-assigned name for this policy.
  final pulumi.Input<String?>? name,

  /// List of network names specifying networks to which this policy is applied.
  final pulumi.Input<List<PolicyNetworkDnsV1beta2>?>? networks,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeNameServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyAlternativeNameServerConfigDnsV1beta2,
            Map<String, dynamic>
          >(alternativeNameServerConfig, (value) => value.toMap()),
      'clientOperationId': ?clientOperationId,
      'description': ?description,
      'enableInboundForwarding': ?enableInboundForwarding,
      'enableLogging': ?enableLogging,
      'kind': ?kind,
      'name': ?name,
      'networks':
          ?pulumi.Input.mapOptionalInputValue<
            List<PolicyNetworkDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  PolicyNetworkDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeNameServerConfig: pulumi.decodeOptionalObjectInput(
        map['alternativeNameServerConfig'],
        PolicyAlternativeNameServerConfigDnsV1beta2.fromMap,
      ),
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enableInboundForwarding: pulumi.decodeOptionalInput(
        map['enableInboundForwarding'],
        pulumi.decodeBool,
      ),
      enableLogging: pulumi.decodeOptionalInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networks: pulumi.decodeOptionalInput(
        map['networks'],
        (value) =>
            pulumi.decodeObjectList(value, PolicyNetworkDnsV1beta2.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
