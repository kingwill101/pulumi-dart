// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_routing_policy_primary_backup_backup_geo_health_checked_targets.dart';

class const RecordSetRoutingPolicyPrimaryBackupBackupGeo({
  /// For A and AAAA types only. The list of targets to be health checked. These can be specified along with `rrdatas` within this item.
  final pulumi.Input<
    RecordSetRoutingPolicyPrimaryBackupBackupGeoHealthCheckedTargets?
  >?
  healthCheckedTargets,

  /// The location name defined in Google Cloud.
  required final pulumi.Input<String> location,

  /// The string data for the records in this record set
  /// whose meaning depends on the DNS type. For TXT record, if the string data contains spaces, add surrounding `\"` if you don't want your string to get split on spaces. To specify a single record value longer than 255 characters such as a TXT record for DKIM, add `\" \"` inside the Terraform configuration string (e.g. `"first255characters\" \"morecharacters"`).
  final pulumi.Input<List<String>?>? rrdatas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheckedTargets':
          ?pulumi.Input.mapOptionalInputValue<
            RecordSetRoutingPolicyPrimaryBackupBackupGeoHealthCheckedTargets,
            Map<String, dynamic>
          >(healthCheckedTargets, (value) => value.toMap()),
      'location': location,
      'rrdatas': ?rrdatas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheckedTargets: pulumi.decodeOptionalObjectInput(
        map['healthCheckedTargets'],
        RecordSetRoutingPolicyPrimaryBackupBackupGeoHealthCheckedTargets
            .fromMap,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      rrdatas: pulumi.decodeOptionalInput(
        map['rrdatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
