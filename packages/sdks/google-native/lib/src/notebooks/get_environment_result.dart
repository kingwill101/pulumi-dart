// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_image_response.dart';
import 'vm_image_response.dart';

/// Result data returned by getEnvironment.
class const GetEnvironmentResult({
  /// Use a container image to start the notebook instance.
  final ContainerImageResponse? containerImage,

  /// The time at which this environment was created.
  final String? createTime,

  /// A brief description of this environment.
  final String? description,

  /// Display name of this environment for the UI.
  final String? displayName,

  /// Name of this environment. Format: `projects/{project_id}/locations/{location}/environments/{environment_id}`
  final String? name,

  /// Path to a Bash script that automatically runs after a notebook instance fully boots up. The path must be a URL or Cloud Storage path. Example: `"gs://path-to-file/file-name"`
  final String? postStartupScript,

  /// Use a Compute Engine VM image to start the notebook instance.
  final VmImageResponse? vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerImage': ?containerImage?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
      'postStartupScript': ?postStartupScript,
      'vmImage': ?vmImage?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerImage: pulumi.decodeNullableObject(
        map['containerImage'],
        ContainerImageResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      postStartupScript: pulumi.decodeOptional(
        map['postStartupScript'],
        pulumi.decodeString,
      ),
      vmImage: pulumi.decodeNullableObject(
        map['vmImage'],
        VmImageResponse.fromMap,
      ),
    );
  }
}
