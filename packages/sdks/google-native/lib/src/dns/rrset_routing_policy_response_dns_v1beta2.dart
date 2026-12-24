// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy_response_dns_v1beta2.dart';
import 'rrset_routing_policy_primary_backup_policy_response_dns_v1beta2.dart';
import 'rrset_routing_policy_wrr_policy_response_dns_v1beta2.dart';

/// A RRSetRoutingPolicy represents ResourceRecordSet data that is returned dynamically with the response varying based on configured properties such as geolocation or by weighted random selection.
class const RRSetRoutingPolicyResponseDnsV1beta2({
  required final pulumi.Input<RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2>
  geo,
  required final pulumi.Input<RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2>
  geoPolicy,
  required final pulumi.Input<String> kind,
  required final pulumi.Input<
    RRSetRoutingPolicyPrimaryBackupPolicyResponseDnsV1beta2
  >
  primaryBackup,
  required final pulumi.Input<RRSetRoutingPolicyWrrPolicyResponseDnsV1beta2>
  wrr,
  required final pulumi.Input<RRSetRoutingPolicyWrrPolicyResponseDnsV1beta2>
  wrrPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geo':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'geoPolicy':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(geoPolicy, (value) => value.toMap()),
      'kind': kind,
      'primaryBackup':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyPrimaryBackupPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(primaryBackup, (value) => value.toMap()),
      'wrr':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyWrrPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(wrr, (value) => value.toMap()),
      'wrrPolicy':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyWrrPolicyResponseDnsV1beta2,
            Map<String, dynamic>
          >(wrrPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geo: pulumi.decodeObjectInput(
        map['geo'],
        RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2.fromMap,
      ),
      geoPolicy: pulumi.decodeObjectInput(
        map['geoPolicy'],
        RRSetRoutingPolicyGeoPolicyResponseDnsV1beta2.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      primaryBackup: pulumi.decodeObjectInput(
        map['primaryBackup'],
        RRSetRoutingPolicyPrimaryBackupPolicyResponseDnsV1beta2.fromMap,
      ),
      wrr: pulumi.decodeObjectInput(
        map['wrr'],
        RRSetRoutingPolicyWrrPolicyResponseDnsV1beta2.fromMap,
      ),
      wrrPolicy: pulumi.decodeObjectInput(
        map['wrrPolicy'],
        RRSetRoutingPolicyWrrPolicyResponseDnsV1beta2.fromMap,
      ),
    );
  }
}
