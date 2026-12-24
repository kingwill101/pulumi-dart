// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_snapshot_schedule_association_snapshot_schedule_association_args_doc}
/// The set of arguments for SnapshotScheduleAssociation.
/// {@endtemplate}
/// {@macro pulumi_redshift_snapshot_schedule_association_snapshot_schedule_association_args_doc}
class const SnapshotScheduleAssociationArgs({
  /// The cluster identifier.
  required final pulumi.Input<String> clusterIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The snapshot schedule identifier.
  required final pulumi.Input<String> scheduleIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterIdentifier': clusterIdentifier,
      'region': ?region,
      'scheduleIdentifier': scheduleIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduleIdentifier: pulumi.decodeInput(
        map['scheduleIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
