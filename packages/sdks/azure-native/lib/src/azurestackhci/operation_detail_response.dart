// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// operation detail.
class const OperationDetailResponse({
  /// operation description.
  required final pulumi.Input<String> description,

  /// error details.
  required final pulumi.Input<ErrorDetailResponse> error,

  /// operation id.
  required final pulumi.Input<String> id,

  /// operation name.
  required final pulumi.Input<String> name,

  /// operation resource id.
  required final pulumi.Input<String> resourceId,

  /// operation status.
  required final pulumi.Input<String> status,

  /// operation type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'error':
          pulumi.Input.mapInputValue<ErrorDetailResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'id': id,
      'name': name,
      'resourceId': resourceId,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      error: pulumi.decodeObjectInput(
        map['error'],
        ErrorDetailResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
