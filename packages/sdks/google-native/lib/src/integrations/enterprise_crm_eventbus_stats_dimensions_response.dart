// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmEventbusStatsDimensionsResponse({
  required final pulumi.Input<String> clientId,

  /// Whether to include or exclude the enums matching the regex.
  required final pulumi.Input<String> enumFilterType,
  required final pulumi.Input<String> errorEnumString,
  required final pulumi.Input<String> retryAttempt,
  required final pulumi.Input<String> taskName,
  required final pulumi.Input<String> taskNumber,

  /// Stats have been or will be aggregated on set fields for any semantically-meaningful combination.
  required final pulumi.Input<String> triggerId,
  required final pulumi.Input<String> warningEnumString,
  required final pulumi.Input<String> workflowId,
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'enumFilterType': enumFilterType,
      'errorEnumString': errorEnumString,
      'retryAttempt': retryAttempt,
      'taskName': taskName,
      'taskNumber': taskNumber,
      'triggerId': triggerId,
      'warningEnumString': warningEnumString,
      'workflowId': workflowId,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      enumFilterType: pulumi.decodeInput(
        map['enumFilterType'],
        pulumi.decodeString,
      ),
      errorEnumString: pulumi.decodeInput(
        map['errorEnumString'],
        pulumi.decodeString,
      ),
      retryAttempt: pulumi.decodeInput(
        map['retryAttempt'],
        pulumi.decodeString,
      ),
      taskName: pulumi.decodeInput(map['taskName'], pulumi.decodeString),
      taskNumber: pulumi.decodeInput(map['taskNumber'], pulumi.decodeString),
      triggerId: pulumi.decodeInput(map['triggerId'], pulumi.decodeString),
      warningEnumString: pulumi.decodeInput(
        map['warningEnumString'],
        pulumi.decodeString,
      ),
      workflowId: pulumi.decodeInput(map['workflowId'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
