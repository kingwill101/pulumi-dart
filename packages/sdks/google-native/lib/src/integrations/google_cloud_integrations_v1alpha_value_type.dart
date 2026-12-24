// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_integrations_v1alpha_boolean_parameter_array.dart';
import 'google_cloud_integrations_v1alpha_double_parameter_array.dart';
import 'google_cloud_integrations_v1alpha_int_parameter_array.dart';
import 'google_cloud_integrations_v1alpha_string_parameter_array.dart';

/// The type of the parameter.
class const GoogleCloudIntegrationsV1alphaValueType({
  /// Boolean Array.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaBooleanParameterArray?>?
  booleanArray,

  /// Boolean.
  final pulumi.Input<bool?>? booleanValue,

  /// Double Number Array.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaDoubleParameterArray?>?
  doubleArray,

  /// Double Number.
  final pulumi.Input<double?>? doubleValue,

  /// Integer Array.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaIntParameterArray?>?
  intArray,

  /// Integer.
  final pulumi.Input<String?>? intValue,

  /// Json.
  final pulumi.Input<String?>? jsonValue,

  /// String Array.
  final pulumi.Input<GoogleCloudIntegrationsV1alphaStringParameterArray?>?
  stringArray,

  /// String.
  final pulumi.Input<String?>? stringValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanArray':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaBooleanParameterArray,
            Map<String, dynamic>
          >(booleanArray, (value) => value.toMap()),
      'booleanValue': ?booleanValue,
      'doubleArray':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaDoubleParameterArray,
            Map<String, dynamic>
          >(doubleArray, (value) => value.toMap()),
      'doubleValue': ?doubleValue,
      'intArray':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaIntParameterArray,
            Map<String, dynamic>
          >(intArray, (value) => value.toMap()),
      'intValue': ?intValue,
      'jsonValue': ?jsonValue,
      'stringArray':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudIntegrationsV1alphaStringParameterArray,
            Map<String, dynamic>
          >(stringArray, (value) => value.toMap()),
      'stringValue': ?stringValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanArray: pulumi.decodeOptionalObjectInput(
        map['booleanArray'],
        GoogleCloudIntegrationsV1alphaBooleanParameterArray.fromMap,
      ),
      booleanValue: pulumi.decodeOptionalInput(
        map['booleanValue'],
        pulumi.decodeBool,
      ),
      doubleArray: pulumi.decodeOptionalObjectInput(
        map['doubleArray'],
        GoogleCloudIntegrationsV1alphaDoubleParameterArray.fromMap,
      ),
      doubleValue: pulumi.decodeOptionalInput(
        map['doubleValue'],
        pulumi.decodeNumber,
      ),
      intArray: pulumi.decodeOptionalObjectInput(
        map['intArray'],
        GoogleCloudIntegrationsV1alphaIntParameterArray.fromMap,
      ),
      intValue: pulumi.decodeOptionalInput(
        map['intValue'],
        pulumi.decodeString,
      ),
      jsonValue: pulumi.decodeOptionalInput(
        map['jsonValue'],
        pulumi.decodeString,
      ),
      stringArray: pulumi.decodeOptionalObjectInput(
        map['stringArray'],
        GoogleCloudIntegrationsV1alphaStringParameterArray.fromMap,
      ),
      stringValue: pulumi.decodeOptionalInput(
        map['stringValue'],
        pulumi.decodeString,
      ),
    );
  }
}
