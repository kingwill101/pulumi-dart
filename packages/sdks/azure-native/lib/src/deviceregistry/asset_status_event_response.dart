// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'message_schema_reference_response.dart';

/// Defines the asset status event properties.
class const AssetStatusEventResponse({
  /// The message schema reference object.
  required final pulumi.Input<MessageSchemaReferenceResponse>
  messageSchemaReference,

  /// The name of the event. Must be unique within the status.events array. This name is used to correlate between the spec and status event information.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageSchemaReference':
          pulumi.Input.mapInputValue<
            MessageSchemaReferenceResponse,
            Map<String, dynamic>
          >(messageSchemaReference, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageSchemaReference: pulumi.decodeObjectInput(
        map['messageSchemaReference'],
        MessageSchemaReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
