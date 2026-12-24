// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_point_ingress_point_configuration.dart';
import 'ingress_point_network_configuration.dart';
import 'ingress_point_timeouts.dart';

/// {@template pulumi_mailmanager_ingress_point_ingress_point_args_doc}
/// The set of arguments for IngressPoint.
/// {@endtemplate}
/// {@macro pulumi_mailmanager_ingress_point_ingress_point_args_doc}
class const IngressPointArgs({
  /// Configuration used to authenticate with the ingress point. See `ingressPointConfiguration` Block for details.
  final pulumi.Input<IngressPointIngressPointConfiguration?>?
  ingressPointConfiguration,

  /// Name of the ingress point.
  final pulumi.Input<String?>? name,

  /// Network configuration for the ingress point. See `networkConfiguration` Block for details. Changing this value forces a new resource.
  final pulumi.Input<IngressPointNetworkConfiguration?>? networkConfiguration,

  /// Region where this resource is managed.
  final pulumi.Input<String?>? region,

  /// Identifier of the rule set applied to the ingress point.
  required final pulumi.Input<String> ruleSetId,

  /// Status to apply to the ingress point. Valid values are `ACTIVE` and `CLOSED`.
  final pulumi.Input<String?>? statusToUpdate,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<IngressPointTimeouts?>? timeouts,

  /// TLS policy for the ingress point. Valid values are `REQUIRED`, `OPTIONAL`, and `FIPS`.
  final pulumi.Input<String?>? tlsPolicy,

  /// Identifier of the traffic policy applied to the ingress point.
  required final pulumi.Input<String> trafficPolicyId,

  /// Type of the ingress point. Valid values are `OPEN`, `AUTH`, and `MTLS`. Changing this value forces a new resource.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ingressPointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointIngressPointConfiguration,
            Map<String, dynamic>
          >(ingressPointConfiguration, (value) => value.toMap()),
      'name': ?name,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'region': ?region,
      'ruleSetId': ruleSetId,
      'statusToUpdate': ?statusToUpdate,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'tlsPolicy': ?tlsPolicy,
      'trafficPolicyId': trafficPolicyId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ingressPointConfiguration: pulumi.decodeOptionalObjectInput(
        map['ingressPointConfiguration'],
        IngressPointIngressPointConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        IngressPointNetworkConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleSetId: pulumi.decodeInput(map['ruleSetId'], pulumi.decodeString),
      statusToUpdate: pulumi.decodeOptionalInput(
        map['statusToUpdate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        IngressPointTimeouts.fromMap,
      ),
      tlsPolicy: pulumi.decodeOptionalInput(
        map['tlsPolicy'],
        pulumi.decodeString,
      ),
      trafficPolicyId: pulumi.decodeInput(
        map['trafficPolicyId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
