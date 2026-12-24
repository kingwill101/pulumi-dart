// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workers_deployment_annotations.dart';
import 'workers_deployment_code_update_strategy.dart';
import 'workers_deployment_version.dart';

/// Input properties used for looking up and filtering WorkersDeployment resources.
class const WorkersDeploymentState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Metadata attached to the deployment.
  final pulumi.Input<WorkersDeploymentAnnotations?>? annotations,
  final pulumi.Input<String?>? authorEmail,

  /// Choose whether to apply Durable Object code updates immediately or defer them. When omitted, the default strategy applies.
  final pulumi.Input<WorkersDeploymentCodeUpdateStrategy?>? codeUpdateStrategy,
  final pulumi.Input<String?>? createdOn,

  /// If set to true, the deployment will be created even if normally blocked by something such rolling back to an older version when a secret has changed.
  final pulumi.Input<bool?>? force,

  /// Name of the script.
  final pulumi.Input<String?>? scriptName,
  final pulumi.Input<String?>? source,

  /// Strategy for routing traffic across the listed versions. `percentage` splits traffic according to each version's `percentage`.
  /// Available values: "percentage".
  final pulumi.Input<String?>? strategy,

  /// Worker versions included in this deployment. Each object must contain a `versionId` UUID and a `percentage`; percentages across all objects must total 100. In the `cf` CLI, pass the entire array as one JSON value to `--versions`, either inline, for example `--versions '[{"versionId":"023e105f-2a42-4f8b-a1c1-73f6a2a30c0f","percentage":100}]'`, or from a JSON file with `--versions @versions.json`.
  final pulumi.Input<List<WorkersDeploymentVersion>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'annotations':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersDeploymentAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'authorEmail': ?authorEmail,
      'codeUpdateStrategy':
          ?pulumi.Input.mapOptionalInputValue<
            WorkersDeploymentCodeUpdateStrategy,
            Map<String, dynamic>
          >(codeUpdateStrategy, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'force': ?force,
      'scriptName': ?scriptName,
      'source': ?source,
      'strategy': ?strategy,
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      annotations: pulumi.decodeOptionalObjectInput(
        map['annotations'],
        WorkersDeploymentAnnotations.fromMap,
      ),
      authorEmail: pulumi.decodeOptionalInput(
        map['authorEmail'],
        pulumi.decodeString,
      ),
      codeUpdateStrategy: pulumi.decodeOptionalObjectInput(
        map['codeUpdateStrategy'],
        WorkersDeploymentCodeUpdateStrategy.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      force: pulumi.decodeOptionalInput(map['force'], pulumi.decodeBool),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      strategy: pulumi.decodeOptionalInput(
        map['strategy'],
        pulumi.decodeString,
      ),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, WorkersDeploymentVersion.fromMap),
      ),
    );
  }
}
