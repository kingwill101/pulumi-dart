// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_deployment_annotations.dart';
import 'workers_deployment_code_update_strategy.dart';
import 'workers_deployment_version.dart';

/// {@template pulumi_index_workers_deployment_workers_deployment_args_doc}
/// The set of arguments for WorkersDeployment.
/// {@endtemplate}
/// {@macro pulumi_index_workers_deployment_workers_deployment_args_doc}
class const WorkersDeploymentArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Metadata attached to the deployment.
  final pulumi.Input<WorkersDeploymentAnnotations?>? annotations,

  /// Choose whether to apply Durable Object code updates immediately or defer them. When omitted, the default strategy applies.
  final pulumi.Input<WorkersDeploymentCodeUpdateStrategy?>? codeUpdateStrategy,

  /// If set to true, the deployment will be created even if normally blocked by something such rolling back to an older version when a secret has changed.
  final pulumi.Input<bool?>? force,

  /// Name of the script.
  required final pulumi.Input<String> scriptName,

  /// Strategy for routing traffic across the listed versions. `percentage` splits traffic according to each version's `percentage`.
  /// Available values: "percentage".
  required final pulumi.Input<String> strategy,

  /// Worker versions included in this deployment. Each object must contain a `versionId` UUID and a `percentage`; percentages across all objects must total 100. In the `cf` CLI, pass the entire array as one JSON value to `--versions`, either inline, for example `--versions '[{"versionId":"023e105f-2a42-4f8b-a1c1-73f6a2a30c0f","percentage":100}]'`, or from a JSON file with `--versions @versions.json`.
  required final pulumi.Input<List<WorkersDeploymentVersion>> versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'annotations':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersDeploymentAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'codeUpdateStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersDeploymentCodeUpdateStrategy,
            Map<String, dynamic>
          >(codeUpdateStrategy, (value) => value.toMap()),
      'force': ?force,
      'scriptName': scriptName,
      'strategy': strategy,
      'versions':
          pulumi.Input.mapInputValue<
            List<WorkersDeploymentVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  WorkersDeploymentVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      annotations: pulumi.decodeOptionalObjectInput(
        map['annotations'],
        WorkersDeploymentAnnotations.fromMap,
      ),
      codeUpdateStrategy: pulumi.decodeOptionalObjectInput(
        map['codeUpdateStrategy'],
        WorkersDeploymentCodeUpdateStrategy.fromMap,
      ),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
      versions: pulumi.decodeInput(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, WorkersDeploymentVersion.fromMap),
      ),
    );
  }
}
