// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_dns_v1beta2.dart';

/// {@template pulumi_dns_v1beta2_resource_record_set_dns_v1beta2_args_doc}
/// The set of arguments for ResourceRecordSet.
/// {@endtemplate}
/// {@macro pulumi_dns_v1beta2_resource_record_set_dns_v1beta2_args_doc}
class const ResourceRecordSetDnsV1beta2Args({
  /// For mutating operation requests only. An optional identifier specified by the client. Must be unique for operation resources in the Operations collection.
  final pulumi.Input<String?>? clientOperationId,
  final pulumi.Input<String?>? kind,
  required final pulumi.Input<String> managedZone,

  /// For example, www.example.com.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Configures dynamic query responses based on either the geo location of the querying user or a weighted round robin based routing policy. A valid ResourceRecordSet contains only rrdata (for static resolution) or a routing_policy (for dynamic resolution).
  final pulumi.Input<RRSetRoutingPolicyDnsV1beta2?>? routingPolicy,

  /// As defined in RFC 1035 (section 5) and RFC 1034 (section 3.6.1) -- see examples.
  final pulumi.Input<List<String>?>? rrdatas,

  /// As defined in RFC 4034 (section 3.2).
  final pulumi.Input<List<String>?>? signatureRrdatas,

  /// Number of seconds that this ResourceRecordSet can be cached by resolvers.
  final pulumi.Input<int?>? ttl,

  /// The identifier of a supported record type. See the list of Supported DNS record types.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientOperationId': ?clientOperationId,
      'kind': ?kind,
      'managedZone': managedZone,
      'name': ?name,
      'project': ?project,
      'routingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyDnsV1beta2,
            Map<String, dynamic>
          >(routingPolicy, (value) => value.toMap()),
      'rrdatas': ?rrdatas,
      'signatureRrdatas': ?signatureRrdatas,
      'ttl': ?ttl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientOperationId: pulumi.decodeOptionalInput(
        map['clientOperationId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      managedZone: pulumi.decodeInput(map['managedZone'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      routingPolicy: pulumi.decodeOptionalObjectInput(
        map['routingPolicy'],
        RRSetRoutingPolicyDnsV1beta2.fromMap,
      ),
      rrdatas: pulumi.decodeOptionalInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureRrdatas: pulumi.decodeOptionalInput(
        map['signatureRrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
