// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'detector_parameter_definition_response.dart';

/// The detector information. By default this is not populated, unless it's specified in expandDetector
class const DetectorResponse({
  /// The Smart Detector description.
  required final pulumi.Input<String> description,

  /// The detector id.
  required final pulumi.Input<String> id,

  /// The Smart Detector image path. By default this is not populated, unless it's specified in expandDetector
  required final pulumi.Input<List<String>> imagePaths,

  /// The Smart Detector name.
  required final pulumi.Input<String> name,

  /// The Smart Detector parameters definitions.'
  required final pulumi.Input<List<DetectorParameterDefinitionResponse>>
  parameterDefinitions,

  /// The detector's parameters.'
  final pulumi.Input<Map<String, dynamic>?>? parameters,

  /// The Smart Detector supported cadences.
  required final pulumi.Input<List<int>> supportedCadences,

  /// The Smart Detector supported resource types.
  required final pulumi.Input<List<String>> supportedResourceTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'id': id,
      'imagePaths': imagePaths,
      'name': name,
      'parameterDefinitions':
          pulumi.Input.mapInputValue<
            List<DetectorParameterDefinitionResponse>,
            List<Map<String, dynamic>>
          >(
            parameterDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  DetectorParameterDefinitionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters': ?parameters,
      'supportedCadences': supportedCadences,
      'supportedResourceTypes': supportedResourceTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      imagePaths: pulumi.decodeInput(
        map['imagePaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameterDefinitions: pulumi.decodeInput(
        map['parameterDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          DetectorParameterDefinitionResponse.fromMap,
        ),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      supportedCadences: pulumi.decodeInput(
        map['supportedCadences'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      supportedResourceTypes: pulumi.decodeInput(
        map['supportedResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
