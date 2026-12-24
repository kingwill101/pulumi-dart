// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image.dart';
import 'vm_image.dart';

/// {@template pulumi_notebooks_v1_environment_args_doc}
/// The set of arguments for Environment.
/// {@endtemplate}
/// {@macro pulumi_notebooks_v1_environment_args_doc}
class const EnvironmentArgs({
  /// Use a container image to start the notebook instance.
  final pulumi.Input<ContainerImage?>? containerImage,

  /// A brief description of this environment.
  final pulumi.Input<String?>? description,

  /// Display name of this environment for the UI.
  final pulumi.Input<String?>? displayName,

  /// Required. User-defined unique ID of this environment. The `environment_id` must be 1 to 63 characters long and contain only lowercase letters, numeric characters, and dashes. The first character must be a lowercase letter and the last character cannot be a dash.
  required final pulumi.Input<String> environmentId,
  final pulumi.Input<String?>? location,

  /// Path to a Bash script that automatically runs after a notebook instance fully boots up. The path must be a URL or Cloud Storage path. Example: `"gs://path-to-file/file-name"`
  final pulumi.Input<String?>? postStartupScript,
  final pulumi.Input<String?>? project,

  /// Use a Compute Engine VM image to start the notebook instance.
  final pulumi.Input<VmImage?>? vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImage':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerImage,
            Map<String, dynamic>
          >(containerImage, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'environmentId': environmentId,
      'location': ?location,
      'postStartupScript': ?postStartupScript,
      'project': ?project,
      'vmImage':
          ?pulumi.Input.mapOptionalInputValue<VmImage, Map<String, dynamic>>(
            vmImage,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImage: pulumi.decodeOptionalObjectInput(
        map['containerImage'],
        ContainerImage.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      postStartupScript: pulumi.decodeOptionalInput(
        map['postStartupScript'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vmImage: pulumi.decodeOptionalObjectInput(
        map['vmImage'],
        VmImage.fromMap,
      ),
    );
  }
}
