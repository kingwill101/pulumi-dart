// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'async_options.dart';
import 'input_mapping.dart';
import 'validation_options.dart';

/// Options allows customized resource handling by Deployment Manager.
class const Options({
  /// Options regarding how to thread async requests.
  final pulumi.Input<List<AsyncOptions>?>? asyncOptions,

  /// The mappings that apply for requests.
  final pulumi.Input<List<InputMapping>?>? inputMappings,

  /// The json path to the field in the resource JSON body into which the resource name should be mapped. Leaving this empty indicates that there should be no mapping performed.
  final pulumi.Input<String?>? nameProperty,

  /// Options for how to validate and process properties on a resource.
  final pulumi.Input<ValidationOptions?>? validationOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AsyncOptions>,
            List<Map<String, dynamic>>
          >(
            asyncOptions,
            (value) =>
                pulumi.Input.encodeList<AsyncOptions, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'inputMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<InputMapping>,
            List<Map<String, dynamic>>
          >(
            inputMappings,
            (value) =>
                pulumi.Input.encodeList<InputMapping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'nameProperty': ?nameProperty,
      'validationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ValidationOptions,
            Map<String, dynamic>
          >(validationOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncOptions: pulumi.decodeOptionalInput(
        map['asyncOptions'],
        (value) => pulumi.decodeObjectList(value, AsyncOptions.fromMap),
      ),
      inputMappings: pulumi.decodeOptionalInput(
        map['inputMappings'],
        (value) => pulumi.decodeObjectList(value, InputMapping.fromMap),
      ),
      nameProperty: pulumi.decodeOptionalInput(
        map['nameProperty'],
        pulumi.decodeString,
      ),
      validationOptions: pulumi.decodeOptionalObjectInput(
        map['validationOptions'],
        ValidationOptions.fromMap,
      ),
    );
  }
}
