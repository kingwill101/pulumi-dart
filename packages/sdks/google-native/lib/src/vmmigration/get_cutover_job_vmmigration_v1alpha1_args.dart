// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmmigration_v1alpha1_get_cutover_job_vmmigration_v1alpha1_args_doc}
/// Arguments for getCutoverJob.
/// {@endtemplate}
/// {@macro pulumi_vmmigration_v1alpha1_get_cutover_job_vmmigration_v1alpha1_args_doc}
class const GetCutoverJobVmmigrationV1alpha1Args({
  required final pulumi.Input<String> cutoverJobId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> migratingVmId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cutoverJobId': cutoverJobId,
      'location': location,
      'migratingVmId': migratingVmId,
      'project': ?project,
      'sourceId': sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cutoverJobId: pulumi.decodeInput(
        map['cutoverJobId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      migratingVmId: pulumi.decodeInput(
        map['migratingVmId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
    );
  }
}
