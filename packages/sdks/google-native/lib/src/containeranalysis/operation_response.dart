// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response_containeranalysis_v1alpha1.dart';

/// This resource represents a long-running operation that is the result of a network API call.
class const OperationResponse({
  /// If the value is `false`, it means the operation is still in progress. If `true`, the operation is completed, and either `error` or `response` is available.
  required final pulumi.Input<bool> done,

  /// The error result of the operation in case of failure or cancellation.
  required final pulumi.Input<StatusResponseContaineranalysisV1alpha1> error,

  /// Service-specific metadata associated with the operation. It typically contains progress information and common metadata such as create time. Some services might not provide such metadata. Any method that returns a long-running operation should document the metadata type, if any.
  required final pulumi.Input<Map<String, String>> metadata,

  /// The server-assigned name, which is only unique within the same service that originally returns it. If you use the default HTTP mapping, the `name` should be a resource name ending with `operations/{unique_id}`.
  required final pulumi.Input<String> name,

  /// The normal, successful response of the operation. If the original method returns no data on success, such as `Delete`, the response is `google.protobuf.Empty`. If the original method is standard `Get`/`Create`/`Update`, the response should be the resource. For other methods, the response should have the type `XxxResponse`, where `Xxx` is the original method name. For example, if the original method name is `TakeSnapshot()`, the inferred response type is `TakeSnapshotResponse`.
  required final pulumi.Input<Map<String, String>> response,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'done': done,
      'error':
          pulumi.Input.mapInputValue<
            StatusResponseContaineranalysisV1alpha1,
            Map<String, dynamic>
          >(error, (value) => value.toMap()),
      'metadata': metadata,
      'name': name,
      'response': response,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      done: pulumi.decodeInput(map['done'], pulumi.decodeBool),
      error: pulumi.decodeObjectInput(
        map['error'],
        StatusResponseContaineranalysisV1alpha1.fromMap,
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      response: pulumi.decodeInput(
        map['response'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
