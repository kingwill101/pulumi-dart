// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_health_check_targets.dart';

/// ResourceRecordSet data for one geo location.
class const RRSetRoutingPolicyGeoPolicyGeoPolicyItem({
  /// For A and AAAA types only. Endpoints to return in the query result only if they are healthy. These can be specified along with rrdata within this item.
  final pulumi.Input<RRSetRoutingPolicyHealthCheckTargets?>?
  healthCheckedTargets,
  final pulumi.Input<String?>? kind,

  /// The geo-location granularity is a GCP region. This location string should correspond to a GCP region. e.g. "us-east1", "southamerica-east1", "asia-east1", etc.
  final pulumi.Input<String?>? location,
  final pulumi.Input<List<String>?>? rrdatas,

  /// DNSSEC generated signatures for all the rrdata within this item. If health checked targets are provided for DNSSEC enabled zones, there's a restriction of 1 IP address per item.
  final pulumi.Input<List<String>?>? signatureRrdatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckedTargets':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyHealthCheckTargets,
            Map<String, dynamic>
          >(healthCheckedTargets, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'rrdatas': ?rrdatas,
      'signatureRrdatas': ?signatureRrdatas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckedTargets: pulumi.decodeOptionalObjectInput(
        map['healthCheckedTargets'],
        RRSetRoutingPolicyHealthCheckTargets.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      rrdatas: pulumi.decodeOptionalInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signatureRrdatas: pulumi.decodeOptionalInput(
        map['signatureRrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
