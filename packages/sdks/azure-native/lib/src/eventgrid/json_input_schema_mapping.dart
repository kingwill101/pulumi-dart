// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_field.dart';
import 'json_field_with_default.dart';

/// This enables publishing to Event Grid using a custom input schema. This can be used to map properties from a custom input JSON schema to the Event Grid event schema.
class const JsonInputSchemaMapping({
  /// The mapping information for the DataVersion property of the Event Grid Event.
  final pulumi.Input<JsonFieldWithDefault?>? dataVersion,

  /// The mapping information for the EventTime property of the Event Grid Event.
  final pulumi.Input<JsonField?>? eventTime,

  /// The mapping information for the EventType property of the Event Grid Event.
  final pulumi.Input<JsonFieldWithDefault?>? eventType,

  /// The mapping information for the Id property of the Event Grid Event.
  final pulumi.Input<JsonField?>? id,

  /// Type of the custom mapping
  /// Expected value is 'Json'.
  required final pulumi.Input<String> inputSchemaMappingType,

  /// The mapping information for the Subject property of the Event Grid Event.
  final pulumi.Input<JsonFieldWithDefault?>? subject,

  /// The mapping information for the Topic property of the Event Grid Event.
  final pulumi.Input<JsonField?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataVersion':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldWithDefault,
            Map<String, dynamic>
          >(dataVersion, (value) => value.toMap()),
      'eventTime':
          ?pulumi.Input.mapOptionalInputValue<JsonField, Map<String, dynamic>>(
            eventTime,
            (value) => value.toMap(),
          ),
      'eventType':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldWithDefault,
            Map<String, dynamic>
          >(eventType, (value) => value.toMap()),
      'id':
          ?pulumi.Input.mapOptionalInputValue<JsonField, Map<String, dynamic>>(
            id,
            (value) => value.toMap(),
          ),
      'inputSchemaMappingType': inputSchemaMappingType,
      'subject':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldWithDefault,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
      'topic':
          ?pulumi.Input.mapOptionalInputValue<JsonField, Map<String, dynamic>>(
            topic,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataVersion: pulumi.decodeOptionalObjectInput(
        map['dataVersion'],
        JsonFieldWithDefault.fromMap,
      ),
      eventTime: pulumi.decodeOptionalObjectInput(
        map['eventTime'],
        JsonField.fromMap,
      ),
      eventType: pulumi.decodeOptionalObjectInput(
        map['eventType'],
        JsonFieldWithDefault.fromMap,
      ),
      id: pulumi.decodeOptionalObjectInput(map['id'], JsonField.fromMap),
      inputSchemaMappingType: pulumi.decodeInput(
        map['inputSchemaMappingType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalObjectInput(
        map['subject'],
        JsonFieldWithDefault.fromMap,
      ),
      topic: pulumi.decodeOptionalObjectInput(map['topic'], JsonField.fromMap),
    );
  }
}
