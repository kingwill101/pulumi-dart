// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_capability_host.dart';

/// {@template pulumi_cognitiveservices_project_capability_host_args_doc}
/// The set of arguments for ProjectCapabilityHost.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_project_capability_host_args_doc}
class const ProjectCapabilityHostArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// The name of the capability host associated with the Cognitive Services Resource
  final pulumi.Input<String?>? capabilityHostName,

  /// [Required] Additional attributes of the entity.
  required final pulumi.Input<ProjectCapabilityHost>
  projectCapabilityHostProperties,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'capabilityHostName': ?capabilityHostName,
      'projectCapabilityHostProperties':
          pulumi.Input.mapInputValue<
            ProjectCapabilityHost,
            Map<String, dynamic>
          >(projectCapabilityHostProperties, (value) => value.toMap()),
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      capabilityHostName: pulumi.decodeOptionalInput(
        map['capabilityHostName'],
        pulumi.decodeString,
      ),
      projectCapabilityHostProperties: pulumi.decodeObjectInput(
        map['projectCapabilityHostProperties'],
        ProjectCapabilityHost.fromMap,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
