// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy_dns_v1beta2.dart';
import 'rrset_routing_policy_primary_backup_policy_dns_v1beta2.dart';
import 'rrset_routing_policy_wrr_policy_dns_v1beta2.dart';

/// A RRSetRoutingPolicy represents ResourceRecordSet data that is returned dynamically with the response varying based on configured properties such as geolocation or by weighted random selection.
class const RRSetRoutingPolicyDnsV1beta2({
  final pulumi.Input<RRSetRoutingPolicyGeoPolicyDnsV1beta2?>? geo,
  final pulumi.Input<RRSetRoutingPolicyGeoPolicyDnsV1beta2?>? geoPolicy,
  final pulumi.Input<String?>? kind,
  final pulumi.Input<RRSetRoutingPolicyPrimaryBackupPolicyDnsV1beta2?>?
  primaryBackup,
  final pulumi.Input<RRSetRoutingPolicyWrrPolicyDnsV1beta2?>? wrr,
  final pulumi.Input<RRSetRoutingPolicyWrrPolicyDnsV1beta2?>? wrrPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyGeoPolicyDnsV1beta2,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'geoPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyGeoPolicyDnsV1beta2,
            Map<String, dynamic>
          >(geoPolicy, (value) => value.toMap()),
      'kind': ?kind,
      'primaryBackup':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyPrimaryBackupPolicyDnsV1beta2,
            Map<String, dynamic>
          >(primaryBackup, (value) => value.toMap()),
      'wrr':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyWrrPolicyDnsV1beta2,
            Map<String, dynamic>
          >(wrr, (value) => value.toMap()),
      'wrrPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyWrrPolicyDnsV1beta2,
            Map<String, dynamic>
          >(wrrPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        RRSetRoutingPolicyGeoPolicyDnsV1beta2.fromMap,
      ),
      geoPolicy: pulumi.decodeOptionalObjectInput(
        map['geoPolicy'],
        RRSetRoutingPolicyGeoPolicyDnsV1beta2.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      primaryBackup: pulumi.decodeOptionalObjectInput(
        map['primaryBackup'],
        RRSetRoutingPolicyPrimaryBackupPolicyDnsV1beta2.fromMap,
      ),
      wrr: pulumi.decodeOptionalObjectInput(
        map['wrr'],
        RRSetRoutingPolicyWrrPolicyDnsV1beta2.fromMap,
      ),
      wrrPolicy: pulumi.decodeOptionalObjectInput(
        map['wrrPolicy'],
        RRSetRoutingPolicyWrrPolicyDnsV1beta2.fromMap,
      ),
    );
  }
}
