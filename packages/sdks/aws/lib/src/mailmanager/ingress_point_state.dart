// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_point_ingress_point_configuration.dart';
import 'ingress_point_network_configuration.dart';
import 'ingress_point_timeouts.dart';

/// Input properties used for looking up and filtering IngressPoint resources.
class const IngressPointState({
  /// DNS A record that identifies your ingress endpoint for email clients.
  final pulumi.Input<String?>? aRecord,

  /// ARN of the Ingress Point.
  final pulumi.Input<String?>? arn,

  /// Timestamp of when the ingress point was created.
  final pulumi.Input<String?>? createdTimestamp,

  /// Configuration used to authenticate with the ingress point. See `ingressPointConfiguration` Block for details.
  final pulumi.Input<IngressPointIngressPointConfiguration?>?
  ingressPointConfiguration,

  /// Timestamp of when the ingress point was last updated.
  final pulumi.Input<String?>? lastUpdatedTimestamp,

  /// Name of the ingress point.
  final pulumi.Input<String?>? name,

  /// Network configuration for the ingress point. See `networkConfiguration` Block for details. Changing this value forces a new resource.
  final pulumi.Input<IngressPointNetworkConfiguration?>? networkConfiguration,

  /// Region where this resource is managed.
  final pulumi.Input<String?>? region,

  /// Identifier of the rule set applied to the ingress point.
  final pulumi.Input<String?>? ruleSetId,

  /// Status of the ingress point.
  final pulumi.Input<String?>? status,

  /// Status to apply to the ingress point. Valid values are `ACTIVE` and `CLOSED`.
  final pulumi.Input<String?>? statusToUpdate,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<IngressPointTimeouts?>? timeouts,

  /// TLS policy for the ingress point. Valid values are `REQUIRED`, `OPTIONAL`, and `FIPS`.
  final pulumi.Input<String?>? tlsPolicy,

  /// Identifier of the traffic policy applied to the ingress point.
  final pulumi.Input<String?>? trafficPolicyId,

  /// Type of the ingress point. Valid values are `OPEN`, `AUTH`, and `MTLS`. Changing this value forces a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aRecord': ?aRecord,
      'arn': ?arn,
      'createdTimestamp': ?createdTimestamp,
      'ingressPointConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointIngressPointConfiguration,
            Map<String, dynamic>
          >(ingressPointConfiguration, (value) => value.toMap()),
      'lastUpdatedTimestamp': ?lastUpdatedTimestamp,
      'name': ?name,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'region': ?region,
      'ruleSetId': ?ruleSetId,
      'status': ?status,
      'statusToUpdate': ?statusToUpdate,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            IngressPointTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'tlsPolicy': ?tlsPolicy,
      'trafficPolicyId': ?trafficPolicyId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aRecord: pulumi.decodeOptionalInput(map['aRecord'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTimestamp: pulumi.decodeOptionalInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      ingressPointConfiguration: pulumi.decodeOptionalObjectInput(
        map['ingressPointConfiguration'],
        IngressPointIngressPointConfiguration.fromMap,
      ),
      lastUpdatedTimestamp: pulumi.decodeOptionalInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        IngressPointNetworkConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleSetId: pulumi.decodeOptionalInput(
        map['ruleSetId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusToUpdate: pulumi.decodeOptionalInput(
        map['statusToUpdate'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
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
      trafficPolicyId: pulumi.decodeOptionalInput(
        map['trafficPolicyId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
