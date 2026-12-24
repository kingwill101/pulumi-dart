// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_set_routing_policy_primary_backup_backup_geo.dart';
import 'record_set_routing_policy_primary_backup_primary.dart';

class const RecordSetRoutingPolicyPrimaryBackup({
  /// The backup geo targets, which provide a regional failover policy for the otherwise global primary targets.
  /// Structure is document above.
  required final pulumi.Input<
    List<RecordSetRoutingPolicyPrimaryBackupBackupGeo>
  >
  backupGeos,

  /// Specifies whether to enable fencing for backup geo queries.
  final pulumi.Input<bool?>? enableGeoFencingForBackups,

  /// The list of global primary targets to be health checked.
  /// Structure is documented below.
  required final pulumi.Input<RecordSetRoutingPolicyPrimaryBackupPrimary>
  primary,

  /// Specifies the percentage of traffic to send to the backup targets even when the primary targets are healthy.
  final pulumi.Input<double?>? trickleRatio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupGeos':
          pulumi.Input.mapInputValue<
            List<RecordSetRoutingPolicyPrimaryBackupBackupGeo>,
            List<Map<String, dynamic>>
          >(
            backupGeos,
            (value) =>
                pulumi.Input.encodeList<
                  RecordSetRoutingPolicyPrimaryBackupBackupGeo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableGeoFencingForBackups': ?enableGeoFencingForBackups,
      'primary':
          pulumi.Input.mapInputValue<
            RecordSetRoutingPolicyPrimaryBackupPrimary,
            Map<String, dynamic>
          >(primary, (value) => value.toMap()),
      'trickleRatio': ?trickleRatio,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupGeos: pulumi.decodeInput(
        map['backupGeos'],
        (value) => pulumi.decodeObjectList(
          value,
          RecordSetRoutingPolicyPrimaryBackupBackupGeo.fromMap,
        ),
      ),
      enableGeoFencingForBackups: pulumi.decodeOptionalInput(
        map['enableGeoFencingForBackups'],
        pulumi.decodeBool,
      ),
      primary: pulumi.decodeObjectInput(
        map['primary'],
        RecordSetRoutingPolicyPrimaryBackupPrimary.fromMap,
      ),
      trickleRatio: pulumi.decodeOptionalInput(
        map['trickleRatio'],
        pulumi.decodeNumber,
      ),
    );
  }
}
