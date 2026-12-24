// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy_response_dns_v1beta2.dart';
import 'rrset_routing_policy_health_check_targets_response_dns_v1beta2.dart';

/// Configures a RRSetRoutingPolicy such that all queries are responded with the primary_targets if they are healthy. And if all of them are unhealthy, then we fallback to a geo localized policy.
class const RRSetRoutingPolicyPrimaryBackupPolicyResponseDnsV1beta2({
  /// Backup targets provide a regional failover policy for the otherwise global primary targets. If serving state is set to BACKUP, this policy essentially becomes a geo routing policy.
  required final pulumi.Input<RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2>
  backupGeoTargets,
  required final pulumi.Input<String> kind,

  /// Endpoints that are health checked before making the routing decision. Unhealthy endpoints are omitted from the results. If all endpoints are unhealthy, we serve a response based on the backup_geo_targets.
  required final pulumi.Input<
    RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2
  >
  primaryTargets,

  /// When serving state is PRIMARY, this field provides the option of sending a small percentage of the traffic to the backup targets.
  required final pulumi.Input<double> trickleTraffic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupGeoTargets':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(backupGeoTargets, (value) => value.toMap()),
      'kind': kind,
      'primaryTargets':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2,
            Map<String, dynamic>
          >(primaryTargets, (value) => value.toMap()),
      'trickleTraffic': trickleTraffic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupGeoTargets: pulumi.decodeObjectInput(
        map['backupGeoTargets'],
        RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      primaryTargets: pulumi.decodeObjectInput(
        map['primaryTargets'],
        RRSetRoutingPolicyHealthCheckTargetsResponseDnsV1beta2.fromMap,
      ),
      trickleTraffic: pulumi.decodeInput(
        map['trickleTraffic'],
        pulumi.decodeNumber,
      ),
    );
  }
}
