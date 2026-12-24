// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_alternative_name_server_config.dart';
import 'policy_network.dart';

/// {@template pulumi_dns_v1_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_dns_v1_policy_args_doc}
class const PolicyArgs({
  /// Sets an alternative name server for the associated networks. When specified, all DNS queries are forwarded to a name server that you choose. Names such as .internal are not available when an alternative name server is specified.
  final pulumi.Input<PolicyAlternativeNameServerConfig?>?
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
  final pulumi.Input<List<PolicyNetwork>?>? networks,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternativeNameServerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyAlternativeNameServerConfig,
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
            List<PolicyNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<PolicyNetwork, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternativeNameServerConfig: pulumi.decodeOptionalObjectInput(
        map['alternativeNameServerConfig'],
        PolicyAlternativeNameServerConfig.fromMap,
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
        (value) => pulumi.decodeObjectList(value, PolicyNetwork.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
