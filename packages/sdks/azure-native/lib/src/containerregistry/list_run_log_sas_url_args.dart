// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_list_run_log_sas_url_args_doc}
/// Arguments for listRunLogSasUrl.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_list_run_log_sas_url_args_doc}
class const ListRunLogSasUrlArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The run ID.
  required final pulumi.Input<String> runId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'runId': runId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
    );
  }
}
