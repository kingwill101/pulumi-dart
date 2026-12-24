// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_deployments_result_deployment_annotations.dart';
import 'get_workers_deployments_result_deployment_code_update_strategy.dart';
import 'get_workers_deployments_result_deployment_version.dart';

class const GetWorkersDeploymentsResultDeployment({
  /// Metadata attached to the deployment.
  required final pulumi.Input<GetWorkersDeploymentsResultDeploymentAnnotations>
  annotations,
  required final pulumi.Input<String> authorEmail,

  /// Choose whether to apply Durable Object code updates immediately or defer them. When omitted, the default strategy applies.
  required final pulumi.Input<
    GetWorkersDeploymentsResultDeploymentCodeUpdateStrategy
  >
  codeUpdateStrategy,
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> source,

  /// Strategy for routing traffic across the listed versions. `percentage` splits traffic according to each version's `percentage`.
  /// Available values: "percentage".
  required final pulumi.Input<String> strategy,

  /// Worker versions included in this deployment. Each object must contain a `versionId` UUID and a `percentage`; percentages across all objects must total 100. In the `cf` CLI, pass the entire array as one JSON value to `--versions`, either inline, for example `--versions '[{"versionId":"023e105f-2a42-4f8b-a1c1-73f6a2a30c0f","percentage":100}]'`, or from a JSON file with `--versions @versions.json`.
  required final pulumi.Input<
    List<GetWorkersDeploymentsResultDeploymentVersion>
  >
  versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations':
          pulumi.Input.mapInputValue<
            GetWorkersDeploymentsResultDeploymentAnnotations,
            Map<String, dynamic>
          >(annotations, (value) => value.toMap()),
      'authorEmail': authorEmail,
      'codeUpdateStrategy':
          pulumi.Input.mapInputValue<
            GetWorkersDeploymentsResultDeploymentCodeUpdateStrategy,
            Map<String, dynamic>
          >(codeUpdateStrategy, (value) => value.toMap()),
      'createdOn': createdOn,
      'id': id,
      'source': source,
      'strategy': strategy,
      'versions':
          pulumi.Input.mapInputValue<
            List<GetWorkersDeploymentsResultDeploymentVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersDeploymentsResultDeploymentVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeObjectInput(
        map['annotations'],
        GetWorkersDeploymentsResultDeploymentAnnotations.fromMap,
      ),
      authorEmail: pulumi.decodeInput(map['authorEmail'], pulumi.decodeString),
      codeUpdateStrategy: pulumi.decodeObjectInput(
        map['codeUpdateStrategy'],
        GetWorkersDeploymentsResultDeploymentCodeUpdateStrategy.fromMap,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
      versions: pulumi.decodeInput(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersDeploymentsResultDeploymentVersion.fromMap,
        ),
      ),
    );
  }
}
