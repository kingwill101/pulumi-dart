// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_v1beta1_get_migration_job_datamigration_v1beta1_args_doc}
/// Arguments for getMigrationJob.
/// {@endtemplate}
/// {@macro pulumi_datamigration_v1beta1_get_migration_job_datamigration_v1beta1_args_doc}
class const GetMigrationJobDatamigrationV1beta1Args({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> migrationJobId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'migrationJobId': migrationJobId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      migrationJobId: pulumi.decodeInput(
        map['migrationJobId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
