// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'async_options_response_deploymentmanager_v2beta.dart';
import 'input_mapping_response_deploymentmanager_v2beta.dart';
import 'validation_options_response_deploymentmanager_v2beta.dart';

/// Options allows customized resource handling by Deployment Manager.
class const OptionsResponseDeploymentmanagerV2beta({
  /// Options regarding how to thread async requests.
  required final pulumi.Input<List<AsyncOptionsResponseDeploymentmanagerV2beta>>
  asyncOptions,

  /// The mappings that apply for requests.
  required final pulumi.Input<List<InputMappingResponseDeploymentmanagerV2beta>>
  inputMappings,

  /// Options for how to validate and process properties on a resource.
  required final pulumi.Input<ValidationOptionsResponseDeploymentmanagerV2beta>
  validationOptions,

  /// Additional properties block described as a jsonSchema, these properties will never be part of the json payload, but they can be consumed by InputMappings, this must be a valid json schema draft-04. The properties specified here will be decouple in a different section. This schema will be merged to the schema validation, and properties here will be extracted From the payload and consumed explicitly by InputMappings. ex: field1: type: string field2: type: number
  required final pulumi.Input<String> virtualProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncOptions':
          pulumi.Input.mapInputValue<
            List<AsyncOptionsResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            asyncOptions,
            (value) =>
                pulumi.Input.encodeList<
                  AsyncOptionsResponseDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputMappings':
          pulumi.Input.mapInputValue<
            List<InputMappingResponseDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            inputMappings,
            (value) =>
                pulumi.Input.encodeList<
                  InputMappingResponseDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validationOptions':
          pulumi.Input.mapInputValue<
            ValidationOptionsResponseDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(validationOptions, (value) => value.toMap()),
      'virtualProperties': virtualProperties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncOptions: pulumi.decodeInput(
        map['asyncOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          AsyncOptionsResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      inputMappings: pulumi.decodeInput(
        map['inputMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          InputMappingResponseDeploymentmanagerV2beta.fromMap,
        ),
      ),
      validationOptions: pulumi.decodeObjectInput(
        map['validationOptions'],
        ValidationOptionsResponseDeploymentmanagerV2beta.fromMap,
      ),
      virtualProperties: pulumi.decodeInput(
        map['virtualProperties'],
        pulumi.decodeString,
      ),
    );
  }
}
