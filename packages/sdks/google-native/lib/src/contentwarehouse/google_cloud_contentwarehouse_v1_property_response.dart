// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_date_time_array_response.dart';
import 'google_cloud_contentwarehouse_v1_enum_array_response.dart';
import 'google_cloud_contentwarehouse_v1_float_array_response.dart';
import 'google_cloud_contentwarehouse_v1_integer_array_response.dart';
import 'google_cloud_contentwarehouse_v1_map_property_response.dart';
import 'google_cloud_contentwarehouse_v1_property_array_response.dart';
import 'google_cloud_contentwarehouse_v1_text_array_response.dart';
import 'google_cloud_contentwarehouse_v1_timestamp_array_response.dart';

/// Property of a document.
class const GoogleCloudContentwarehouseV1PropertyResponse({
  /// Date time property values. It is not supported by CMEK compliant deployment.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1DateTimeArrayResponse
  >
  dateTimeValues,

  /// Enum property values.
  required final pulumi.Input<GoogleCloudContentwarehouseV1EnumArrayResponse>
  enumValues,

  /// Float property values.
  required final pulumi.Input<GoogleCloudContentwarehouseV1FloatArrayResponse>
  floatValues,

  /// Integer property values.
  required final pulumi.Input<GoogleCloudContentwarehouseV1IntegerArrayResponse>
  integerValues,

  /// Map property values.
  required final pulumi.Input<GoogleCloudContentwarehouseV1MapPropertyResponse>
  mapProperty,

  /// Must match the name of a PropertyDefinition in the DocumentSchema.
  required final pulumi.Input<String> name,

  /// Nested structured data property values.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1PropertyArrayResponse
  >
  propertyValues,

  /// String/text property values.
  required final pulumi.Input<GoogleCloudContentwarehouseV1TextArrayResponse>
  textValues,

  /// Timestamp property values. It is not supported by CMEK compliant deployment.
  required final pulumi.Input<
    GoogleCloudContentwarehouseV1TimestampArrayResponse
  >
  timestampValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1DateTimeArrayResponse,
            Map<String, dynamic>
          >(dateTimeValues, (value) => value.toMap()),
      'enumValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1EnumArrayResponse,
            Map<String, dynamic>
          >(enumValues, (value) => value.toMap()),
      'floatValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1FloatArrayResponse,
            Map<String, dynamic>
          >(floatValues, (value) => value.toMap()),
      'integerValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1IntegerArrayResponse,
            Map<String, dynamic>
          >(integerValues, (value) => value.toMap()),
      'mapProperty':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1MapPropertyResponse,
            Map<String, dynamic>
          >(mapProperty, (value) => value.toMap()),
      'name': name,
      'propertyValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1PropertyArrayResponse,
            Map<String, dynamic>
          >(propertyValues, (value) => value.toMap()),
      'textValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1TextArrayResponse,
            Map<String, dynamic>
          >(textValues, (value) => value.toMap()),
      'timestampValues':
          pulumi.Input.mapInputValue<
            GoogleCloudContentwarehouseV1TimestampArrayResponse,
            Map<String, dynamic>
          >(timestampValues, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateTimeValues: pulumi.decodeObjectInput(
        map['dateTimeValues'],
        GoogleCloudContentwarehouseV1DateTimeArrayResponse.fromMap,
      ),
      enumValues: pulumi.decodeObjectInput(
        map['enumValues'],
        GoogleCloudContentwarehouseV1EnumArrayResponse.fromMap,
      ),
      floatValues: pulumi.decodeObjectInput(
        map['floatValues'],
        GoogleCloudContentwarehouseV1FloatArrayResponse.fromMap,
      ),
      integerValues: pulumi.decodeObjectInput(
        map['integerValues'],
        GoogleCloudContentwarehouseV1IntegerArrayResponse.fromMap,
      ),
      mapProperty: pulumi.decodeObjectInput(
        map['mapProperty'],
        GoogleCloudContentwarehouseV1MapPropertyResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      propertyValues: pulumi.decodeObjectInput(
        map['propertyValues'],
        GoogleCloudContentwarehouseV1PropertyArrayResponse.fromMap,
      ),
      textValues: pulumi.decodeObjectInput(
        map['textValues'],
        GoogleCloudContentwarehouseV1TextArrayResponse.fromMap,
      ),
      timestampValues: pulumi.decodeObjectInput(
        map['timestampValues'],
        GoogleCloudContentwarehouseV1TimestampArrayResponse.fromMap,
      ),
    );
  }
}
