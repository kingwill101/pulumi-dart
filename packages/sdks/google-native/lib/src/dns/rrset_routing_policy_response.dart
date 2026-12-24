// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rrset_routing_policy_geo_policy_response.dart';
import 'rrset_routing_policy_primary_backup_policy_response.dart';
import 'rrset_routing_policy_wrr_policy_response.dart';

/// A RRSetRoutingPolicy represents ResourceRecordSet data that is returned dynamically with the response varying based on configured properties such as geolocation or by weighted random selection.
class const RRSetRoutingPolicyResponse({
  required final pulumi.Input<RRSetRoutingPolicyGeoPolicyResponse> geo,
  required final pulumi.Input<String> kind,
  required final pulumi.Input<RRSetRoutingPolicyPrimaryBackupPolicyResponse>
  primaryBackup,
  required final pulumi.Input<RRSetRoutingPolicyWrrPolicyResponse> wrr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'geo':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyGeoPolicyResponse,
            Map<String, dynamic>
          >(geo, (value) => value.toMap()),
      'kind': kind,
      'primaryBackup':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyPrimaryBackupPolicyResponse,
            Map<String, dynamic>
          >(primaryBackup, (value) => value.toMap()),
      'wrr':
          pulumi.Input.mapInputValue<
            RRSetRoutingPolicyWrrPolicyResponse,
            Map<String, dynamic>
          >(wrr, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      geo: pulumi.decodeObjectInput(
        map['geo'],
        RRSetRoutingPolicyGeoPolicyResponse.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      primaryBackup: pulumi.decodeObjectInput(
        map['primaryBackup'],
        RRSetRoutingPolicyPrimaryBackupPolicyResponse.fromMap,
      ),
      wrr: pulumi.decodeObjectInput(
        map['wrr'],
        RRSetRoutingPolicyWrrPolicyResponse.fromMap,
      ),
    );
  }
}
