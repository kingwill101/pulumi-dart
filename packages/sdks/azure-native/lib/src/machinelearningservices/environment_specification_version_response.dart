// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inference_container_properties_response.dart';

/// Environment specification version details.
/// &lt;see href="https://repo2docker.readthedocs.io/en/latest/specification.html" /&gt;
class const EnvironmentSpecificationVersionResponse({
  /// Standard configuration file used by Conda that lets you install any kind of package, including Python, R, and C/C++ packages.
  /// &lt;see href="https://repo2docker.readthedocs.io/en/latest/config_files.html#environment-yml-install-a-conda-environment" /&gt;
  final pulumi.Input<String?>? condaFile,

  /// The asset description text.
  final pulumi.Input<String?>? description,

  /// Configuration settings for Docker.
  final pulumi.Input<dynamic>? docker,

  /// Environment specification is either user managed or curated by the Azure ML service
  /// &lt;see href="https://docs.microsoft.com/en-us/azure/machine-learning/resource-curated-environments" /&gt;
  required final pulumi.Input<String> environmentSpecificationType,

  /// Defines configuration specific to inference.
  final pulumi.Input<InferenceContainerPropertiesResponse?>?
  inferenceContainerProperties,

  /// If the name version are system generated (anonymous registration).
  final pulumi.Input<bool?>? isAnonymous,

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condaFile': ?condaFile,
      'description': ?description,
      'docker': ?docker,
      'environmentSpecificationType': environmentSpecificationType,
      'inferenceContainerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            InferenceContainerPropertiesResponse,
            Map<String, dynamic>
          >(inferenceContainerProperties, (value) => value.toMap()),
      'isAnonymous': ?isAnonymous,
      'properties': ?properties,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condaFile: pulumi.decodeOptionalInput(
        map['condaFile'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      docker: pulumi.decodeOptionalInput(map['docker'], (value) => value),
      environmentSpecificationType: pulumi.decodeInput(
        map['environmentSpecificationType'],
        pulumi.decodeString,
      ),
      inferenceContainerProperties: pulumi.decodeOptionalObjectInput(
        map['inferenceContainerProperties'],
        InferenceContainerPropertiesResponse.fromMap,
      ),
      isAnonymous: pulumi.decodeOptionalInput(
        map['isAnonymous'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
