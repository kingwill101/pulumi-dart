// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_message_schema_reference_response.dart';
import 'status_error_response.dart';

/// Defines the asset status dataset properties.
class const NamespaceAssetStatusDatasetResponse({
  /// Object to transfer and persist errors that originate from the edge.
  required final pulumi.Input<StatusErrorResponse> error,

  /// The message schema reference object.
  required final pulumi.Input<NamespaceMessageSchemaReferenceResponse>
  messageSchemaReference,

  /// The name of the dataset. Must be unique within the status.datasets array. This name is used to correlate between the spec and status dataset information.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error':
          pulumi.Input.mapInputValue<StatusErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'messageSchemaReference':
          pulumi.Input.mapInputValue<
            NamespaceMessageSchemaReferenceResponse,
            Map<String, dynamic>
          >(messageSchemaReference, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusErrorResponse.fromMap,
      ),
      messageSchemaReference: pulumi.decodeObjectInput(
        map['messageSchemaReference'],
        NamespaceMessageSchemaReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
