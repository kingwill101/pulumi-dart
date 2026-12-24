// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets status of current and latest SCOM managed instance operation.
class const ManagedInstanceOperationStatusResponse({
  /// Operation id
  required final pulumi.Input<String> id,

  /// Operation Name
  required final pulumi.Input<String> operationName,

  /// Operation status
  required final pulumi.Input<String> operationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'operationName': operationName,
      'operationState': operationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      operationName: pulumi.decodeInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      operationState: pulumi.decodeInput(
        map['operationState'],
        pulumi.decodeString,
      ),
    );
  }
}
