// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'json_field_response.dart';
import 'json_field_with_default_response.dart';

/// This enables publishing to Event Grid using a custom input schema. This can be used to map properties from a custom input JSON schema to the Event Grid event schema.
class const JsonInputSchemaMappingResponse({
  /// The mapping information for the DataVersion property of the Event Grid Event.
  final pulumi.Input<JsonFieldWithDefaultResponse?>? dataVersion,

  /// The mapping information for the EventTime property of the Event Grid Event.
  final pulumi.Input<JsonFieldResponse?>? eventTime,

  /// The mapping information for the EventType property of the Event Grid Event.
  final pulumi.Input<JsonFieldWithDefaultResponse?>? eventType,

  /// The mapping information for the Id property of the Event Grid Event.
  final pulumi.Input<JsonFieldResponse?>? id,

  /// Type of the custom mapping
  /// Expected value is 'Json'.
  required final pulumi.Input<String> inputSchemaMappingType,

  /// The mapping information for the Subject property of the Event Grid Event.
  final pulumi.Input<JsonFieldWithDefaultResponse?>? subject,

  /// The mapping information for the Topic property of the Event Grid Event.
  final pulumi.Input<JsonFieldResponse?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataVersion':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldWithDefaultResponse,
            Map<String, dynamic>
          >(dataVersion, (value) => value.toMap()),
      'eventTime':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldResponse,
            Map<String, dynamic>
          >(eventTime, (value) => value.toMap()),
      'eventType':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldWithDefaultResponse,
            Map<String, dynamic>
          >(eventType, (value) => value.toMap()),
      'id':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldResponse,
            Map<String, dynamic>
          >(id, (value) => value.toMap()),
      'inputSchemaMappingType': inputSchemaMappingType,
      'subject':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldWithDefaultResponse,
            Map<String, dynamic>
          >(subject, (value) => value.toMap()),
      'topic':
          ?pulumi.Input.mapOptionalInputValue<
            JsonFieldResponse,
            Map<String, dynamic>
          >(topic, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataVersion: pulumi.decodeOptionalObjectInput(
        map['dataVersion'],
        JsonFieldWithDefaultResponse.fromMap,
      ),
      eventTime: pulumi.decodeOptionalObjectInput(
        map['eventTime'],
        JsonFieldResponse.fromMap,
      ),
      eventType: pulumi.decodeOptionalObjectInput(
        map['eventType'],
        JsonFieldWithDefaultResponse.fromMap,
      ),
      id: pulumi.decodeOptionalObjectInput(
        map['id'],
        JsonFieldResponse.fromMap,
      ),
      inputSchemaMappingType: pulumi.decodeInput(
        map['inputSchemaMappingType'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalObjectInput(
        map['subject'],
        JsonFieldWithDefaultResponse.fromMap,
      ),
      topic: pulumi.decodeOptionalObjectInput(
        map['topic'],
        JsonFieldResponse.fromMap,
      ),
    );
  }
}
