// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contentwarehouse_v1_date_time_array.dart';
import 'google_cloud_contentwarehouse_v1_enum_array.dart';
import 'google_cloud_contentwarehouse_v1_float_array.dart';
import 'google_cloud_contentwarehouse_v1_integer_array.dart';
import 'google_cloud_contentwarehouse_v1_map_property.dart';
import 'google_cloud_contentwarehouse_v1_property_array.dart';
import 'google_cloud_contentwarehouse_v1_text_array.dart';
import 'google_cloud_contentwarehouse_v1_timestamp_array.dart';

/// Property of a document.
class const GoogleCloudContentwarehouseV1Property({
  /// Date time property values. It is not supported by CMEK compliant deployment.
  final pulumi.Input<GoogleCloudContentwarehouseV1DateTimeArray?>?
  dateTimeValues,

  /// Enum property values.
  final pulumi.Input<GoogleCloudContentwarehouseV1EnumArray?>? enumValues,

  /// Float property values.
  final pulumi.Input<GoogleCloudContentwarehouseV1FloatArray?>? floatValues,

  /// Integer property values.
  final pulumi.Input<GoogleCloudContentwarehouseV1IntegerArray?>? integerValues,

  /// Map property values.
  final pulumi.Input<GoogleCloudContentwarehouseV1MapProperty?>? mapProperty,

  /// Must match the name of a PropertyDefinition in the DocumentSchema.
  required final pulumi.Input<String> name,

  /// Nested structured data property values.
  final pulumi.Input<GoogleCloudContentwarehouseV1PropertyArray?>?
  propertyValues,

  /// String/text property values.
  final pulumi.Input<GoogleCloudContentwarehouseV1TextArray?>? textValues,

  /// Timestamp property values. It is not supported by CMEK compliant deployment.
  final pulumi.Input<GoogleCloudContentwarehouseV1TimestampArray?>?
  timestampValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateTimeValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1DateTimeArray,
            Map<String, dynamic>
          >(dateTimeValues, (value) => value.toMap()),
      'enumValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1EnumArray,
            Map<String, dynamic>
          >(enumValues, (value) => value.toMap()),
      'floatValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1FloatArray,
            Map<String, dynamic>
          >(floatValues, (value) => value.toMap()),
      'integerValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1IntegerArray,
            Map<String, dynamic>
          >(integerValues, (value) => value.toMap()),
      'mapProperty':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1MapProperty,
            Map<String, dynamic>
          >(mapProperty, (value) => value.toMap()),
      'name': name,
      'propertyValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1PropertyArray,
            Map<String, dynamic>
          >(propertyValues, (value) => value.toMap()),
      'textValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1TextArray,
            Map<String, dynamic>
          >(textValues, (value) => value.toMap()),
      'timestampValues':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContentwarehouseV1TimestampArray,
            Map<String, dynamic>
          >(timestampValues, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateTimeValues: pulumi.decodeOptionalObjectInput(
        map['dateTimeValues'],
        GoogleCloudContentwarehouseV1DateTimeArray.fromMap,
      ),
      enumValues: pulumi.decodeOptionalObjectInput(
        map['enumValues'],
        GoogleCloudContentwarehouseV1EnumArray.fromMap,
      ),
      floatValues: pulumi.decodeOptionalObjectInput(
        map['floatValues'],
        GoogleCloudContentwarehouseV1FloatArray.fromMap,
      ),
      integerValues: pulumi.decodeOptionalObjectInput(
        map['integerValues'],
        GoogleCloudContentwarehouseV1IntegerArray.fromMap,
      ),
      mapProperty: pulumi.decodeOptionalObjectInput(
        map['mapProperty'],
        GoogleCloudContentwarehouseV1MapProperty.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      propertyValues: pulumi.decodeOptionalObjectInput(
        map['propertyValues'],
        GoogleCloudContentwarehouseV1PropertyArray.fromMap,
      ),
      textValues: pulumi.decodeOptionalObjectInput(
        map['textValues'],
        GoogleCloudContentwarehouseV1TextArray.fromMap,
      ),
      timestampValues: pulumi.decodeOptionalObjectInput(
        map['timestampValues'],
        GoogleCloudContentwarehouseV1TimestampArray.fromMap,
      ),
    );
  }
}
