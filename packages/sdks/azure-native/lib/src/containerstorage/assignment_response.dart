// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_status_response.dart';

/// Assignment Properties
class const AssignmentResponse({
  /// Resource id for the assigned resource
  required final pulumi.Input<String> id,

  /// Indicates if the assignment is in a usable state
  required final pulumi.Input<AssignmentStatusResponse> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'status':
          pulumi.Input.mapInputValue<
            AssignmentStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(
        map['status'],
        AssignmentStatusResponse.fromMap,
      ),
    );
  }
}
