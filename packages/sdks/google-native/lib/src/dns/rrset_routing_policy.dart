// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy.dart';
import 'rrset_routing_policy_primary_backup_policy.dart';
import 'rrset_routing_policy_wrr_policy.dart';

/// A RRSetRoutingPolicy represents ResourceRecordSet data that is returned dynamically with the response varying based on configured properties such as geolocation or by weighted random selection.
class const RRSetRoutingPolicy({
  final pulumi.Input<RRSetRoutingPolicyGeoPolicy?>? geo,
  final pulumi.Input<String?>? kind,
  final pulumi.Input<RRSetRoutingPolicyPrimaryBackupPolicy?>? primaryBackup,
  final pulumi.Input<RRSetRoutingPolicyWrrPolicy?>? wrr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geo':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyGeoPolicy,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'kind': ?kind,
      'primaryBackup':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyPrimaryBackupPolicy,
            Map<String, dynamic>
          >(primaryBackup, (value) => value.toMap()),
      'wrr':
          ?pulumi.Input.mapOptionalInputValue<
            RRSetRoutingPolicyWrrPolicy,
            Map<String, dynamic>
          >(wrr, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geo: pulumi.decodeOptionalObjectInput(
        map['geo'],
        RRSetRoutingPolicyGeoPolicy.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      primaryBackup: pulumi.decodeOptionalObjectInput(
        map['primaryBackup'],
        RRSetRoutingPolicyPrimaryBackupPolicy.fromMap,
      ),
      wrr: pulumi.decodeOptionalObjectInput(
        map['wrr'],
        RRSetRoutingPolicyWrrPolicy.fromMap,
      ),
    );
  }
}
