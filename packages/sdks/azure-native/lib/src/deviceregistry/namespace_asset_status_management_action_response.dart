// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_message_schema_reference_response.dart';
import 'status_error_response.dart';

/// Defines the asset status action properties.
class const NamespaceAssetStatusManagementActionResponse({
  /// Object to transfer and persist errors that originate from the edge.
  required final pulumi.Input<StatusErrorResponse> error,

  /// The name of the action. Must be unique within the status.actions array. This name is used to correlate between the spec and status event information.
  required final pulumi.Input<String> name,

  /// The request message schema reference object for the action.
  required final pulumi.Input<NamespaceMessageSchemaReferenceResponse>
  requestMessageSchemaReference,

  /// The response message schema reference object for the action.
  required final pulumi.Input<NamespaceMessageSchemaReferenceResponse>
  responseMessageSchemaReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<StatusErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'name': name,
      'requestMessageSchemaReference':
          pulumi.Input.mapInputValue<
            NamespaceMessageSchemaReferenceResponse,
            Map<String, dynamic>
          >(requestMessageSchemaReference, (value) => value.toMap()),
      'responseMessageSchemaReference':
          pulumi.Input.mapInputValue<
            NamespaceMessageSchemaReferenceResponse,
            Map<String, dynamic>
          >(responseMessageSchemaReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusErrorResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requestMessageSchemaReference: pulumi.decodeObjectInput(
        map['requestMessageSchemaReference'],
        NamespaceMessageSchemaReferenceResponse.fromMap,
      ),
      responseMessageSchemaReference: pulumi.decodeObjectInput(
        map['responseMessageSchemaReference'],
        NamespaceMessageSchemaReferenceResponse.fromMap,
      ),
    );
  }
}
