// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagemover_job_definition_args_doc}
/// The set of arguments for JobDefinition.
/// {@endtemplate}
/// {@macro pulumi_storagemover_job_definition_args_doc}
class const JobDefinitionArgs({
  /// Name of the Agent to assign for new Job Runs of this Job Definition.
  final pulumi.Input<String?>? agentName,

  /// Strategy to use for copy.
  required final pulumi.Input<dynamic> copyMode,

  /// A description for the Job Definition. OnPremToCloud is for migrating data from on-premises to cloud. CloudToCloud is for migrating data between cloud to cloud.
  final pulumi.Input<String?>? description,

  /// The name of the Job Definition resource.
  final pulumi.Input<String?>? jobDefinitionName,

  /// The name of the Project resource.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the source Endpoint.
  required final pulumi.Input<String> sourceName,

  /// The subpath to use when reading from the source Endpoint.
  final pulumi.Input<String?>? sourceSubpath,

  /// The name of the Storage Mover resource.
  required final pulumi.Input<String> storageMoverName,

  /// The name of the target Endpoint.
  required final pulumi.Input<String> targetName,

  /// The subpath to use when writing to the target Endpoint.
  final pulumi.Input<String?>? targetSubpath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': ?agentName,
      'copyMode': copyMode,
      'description': ?description,
      'jobDefinitionName': ?jobDefinitionName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'sourceName': sourceName,
      'sourceSubpath': ?sourceSubpath,
      'storageMoverName': storageMoverName,
      'targetName': targetName,
      'targetSubpath': ?targetSubpath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeOptionalInput(
        map['agentName'],
        pulumi.decodeString,
      ),
      copyMode: pulumi.decodeInput(map['copyMode'], (value) => value),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      jobDefinitionName: pulumi.decodeOptionalInput(
        map['jobDefinitionName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceSubpath: pulumi.decodeOptionalInput(
        map['sourceSubpath'],
        pulumi.decodeString,
      ),
      storageMoverName: pulumi.decodeInput(
        map['storageMoverName'],
        pulumi.decodeString,
      ),
      targetName: pulumi.decodeInput(map['targetName'], pulumi.decodeString),
      targetSubpath: pulumi.decodeOptionalInput(
        map['targetSubpath'],
        pulumi.decodeString,
      ),
    );
  }
}
