// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_deployment_annotations.dart';
import 'get_workers_deployment_code_update_strategy.dart';
import 'get_workers_deployment_version.dart';

/// Result data returned by getWorkersDeployment.
class const GetWorkersDeploymentResult({
  /// Identifier.
  final String? accountId,

  /// Metadata attached to the deployment.
  final GetWorkersDeploymentAnnotations? annotations,
  final String? authorEmail,

  /// Choose whether to apply Durable Object code updates immediately or defer them. When omitted, the default strategy applies.
  final GetWorkersDeploymentCodeUpdateStrategy? codeUpdateStrategy,
  final String? createdOn,
  final String? deploymentId,

  /// The ID of this resource.
  final String? id,

  /// Name of the script.
  final String? scriptName,
  final String? source,

  /// Strategy for routing traffic across the listed versions. `percentage` splits traffic according to each version's `percentage`.
  /// Available values: "percentage".
  final String? strategy,

  /// Worker versions included in this deployment. Each object must contain a `versionId` UUID and a `percentage`; percentages across all objects must total 100. In the `cf` CLI, pass the entire array as one JSON value to `--versions`, either inline, for example `--versions '[{"versionId":"023e105f-2a42-4f8b-a1c1-73f6a2a30c0f","percentage":100}]'`, or from a JSON file with `--versions @versions.json`.
  final List<GetWorkersDeploymentVersion>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'annotations': ?annotations?.toMap(),
      'authorEmail': ?authorEmail,
      'codeUpdateStrategy': ?codeUpdateStrategy?.toMap(),
      'createdOn': ?createdOn,
      'deploymentId': ?deploymentId,
      'id': ?id,
      'scriptName': ?scriptName,
      'source': ?source,
      'strategy': ?strategy,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkersDeploymentVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      annotations: pulumi.decodeNullableObject(
        map['annotations'],
        GetWorkersDeploymentAnnotations.fromMap,
      ),
      authorEmail: pulumi.decodeOptional(
        map['authorEmail'],
        pulumi.decodeString,
      ),
      codeUpdateStrategy: pulumi.decodeNullableObject(
        map['codeUpdateStrategy'],
        GetWorkersDeploymentCodeUpdateStrategy.fromMap,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      strategy: pulumi.decodeOptional(map['strategy'], pulumi.decodeString),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkersDeploymentVersion.fromMap),
      ),
    );
  }
}
