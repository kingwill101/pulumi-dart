// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'async_options_response.dart';
import 'input_mapping_response.dart';
import 'validation_options_response.dart';

/// Options allows customized resource handling by Deployment Manager.
class const OptionsResponse({
  /// Options regarding how to thread async requests.
  required final pulumi.Input<List<AsyncOptionsResponse>> asyncOptions,

  /// The mappings that apply for requests.
  required final pulumi.Input<List<InputMappingResponse>> inputMappings,

  /// The json path to the field in the resource JSON body into which the resource name should be mapped. Leaving this empty indicates that there should be no mapping performed.
  required final pulumi.Input<String> nameProperty,

  /// Options for how to validate and process properties on a resource.
  required final pulumi.Input<ValidationOptionsResponse> validationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncOptions':
          pulumi.Input.mapInputValue<
            List<AsyncOptionsResponse>,
            List<Map<String, dynamic>>
          >(
            asyncOptions,
            (value) =>
                pulumi.Input.encodeList<
                  AsyncOptionsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputMappings':
          pulumi.Input.mapInputValue<
            List<InputMappingResponse>,
            List<Map<String, dynamic>>
          >(
            inputMappings,
            (value) =>
                pulumi.Input.encodeList<
                  InputMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nameProperty': nameProperty,
      'validationOptions':
          pulumi.Input.mapInputValue<
            ValidationOptionsResponse,
            Map<String, dynamic>
          >(validationOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncOptions: pulumi.decodeInput(
        map['asyncOptions'],
        (value) => pulumi.decodeObjectList(value, AsyncOptionsResponse.fromMap),
      ),
      inputMappings: pulumi.decodeInput(
        map['inputMappings'],
        (value) => pulumi.decodeObjectList(value, InputMappingResponse.fromMap),
      ),
      nameProperty: pulumi.decodeInput(
        map['nameProperty'],
        pulumi.decodeString,
      ),
      validationOptions: pulumi.decodeObjectInput(
        map['validationOptions'],
        ValidationOptionsResponse.fromMap,
      ),
    );
  }
}
