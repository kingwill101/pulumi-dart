// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_boolean_parameter_array_response.dart';
import 'google_cloud_integrations_v1alpha_double_parameter_array_response.dart';
import 'google_cloud_integrations_v1alpha_int_parameter_array_response.dart';
import 'google_cloud_integrations_v1alpha_string_parameter_array_response.dart';

/// The type of the parameter.
class const GoogleCloudIntegrationsV1alphaValueTypeResponse({
  /// Boolean Array.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaBooleanParameterArrayResponse
  >
  booleanArray,

  /// Boolean.
  required final pulumi.Input<bool> booleanValue,

  /// Double Number Array.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaDoubleParameterArrayResponse
  >
  doubleArray,

  /// Double Number.
  required final pulumi.Input<double> doubleValue,

  /// Integer Array.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaIntParameterArrayResponse
  >
  intArray,

  /// Integer.
  required final pulumi.Input<String> intValue,

  /// Json.
  required final pulumi.Input<String> jsonValue,

  /// String Array.
  required final pulumi.Input<
    GoogleCloudIntegrationsV1alphaStringParameterArrayResponse
  >
  stringArray,

  /// String.
  required final pulumi.Input<String> stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanArray':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaBooleanParameterArrayResponse,
            Map<String, dynamic>
          >(booleanArray, (value) => value.toMap()),
      'booleanValue': booleanValue,
      'doubleArray':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaDoubleParameterArrayResponse,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': doubleValue,
      'intArray':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaIntParameterArrayResponse,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': intValue,
      'jsonValue': jsonValue,
      'stringArray':
          pulumi.Input.mapInputValue<
            GoogleCloudIntegrationsV1alphaStringParameterArrayResponse,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanArray: pulumi.decodeObjectInput(
        map['booleanArray'],
        GoogleCloudIntegrationsV1alphaBooleanParameterArrayResponse.fromMap,
      ),
      booleanValue: pulumi.decodeInput(map['booleanValue'], pulumi.decodeBool),
      doubleArray: pulumi.decodeObjectInput(
        map['doubleArray'],
        GoogleCloudIntegrationsV1alphaDoubleParameterArrayResponse.fromMap,
      ),
      doubleValue: pulumi.decodeInput(map['doubleValue'], pulumi.decodeNumber),
      intArray: pulumi.decodeObjectInput(
        map['intArray'],
        GoogleCloudIntegrationsV1alphaIntParameterArrayResponse.fromMap,
      ),
      intValue: pulumi.decodeInput(map['intValue'], pulumi.decodeString),
      jsonValue: pulumi.decodeInput(map['jsonValue'], pulumi.decodeString),
      stringArray: pulumi.decodeObjectInput(
        map['stringArray'],
        GoogleCloudIntegrationsV1alphaStringParameterArrayResponse.fromMap,
      ),
      stringValue: pulumi.decodeInput(map['stringValue'], pulumi.decodeString),
    );
  }
}
