// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_synchronization_job_synchronization_job_args_doc}
/// The set of arguments for SynchronizationJob.
/// {@endtemplate}
/// {@macro pulumi_index_synchronization_job_synchronization_job_args_doc}
class const SynchronizationJobArgs({
  /// Whether the provisioning job is enabled. Default state is `true`.
  final pulumi.Input<bool?>? enabled,

  /// The ID of the service principal for which this synchronization job should be created. Changing this field forces a new resource to be created.
  required final pulumi.Input<String> servicePrincipalId,

  /// Identifier of the synchronization template this job is based on.
  required final pulumi.Input<String> templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'servicePrincipalId': servicePrincipalId,
      'templateId': templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      templateId: pulumi.decodeInput(map['templateId'], pulumi.decodeString),
    );
  }
}
