// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of business process mapping.
class const BusinessProcessMappingItemResponse({
  /// The logic app resource id.
  final pulumi.Input<String?>? logicAppResourceId,

  /// The operation name.
  final pulumi.Input<String?>? operationName,

  /// The mapping item operation type of the business process.
  final pulumi.Input<String?>? operationType,

  /// The workflow name within the logic app.
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logicAppResourceId': ?logicAppResourceId,
      'operationName': ?operationName,
      'operationType': ?operationType,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logicAppResourceId: pulumi.decodeOptionalInput(
        map['logicAppResourceId'],
        pulumi.decodeString,
      ),
      operationName: pulumi.decodeOptionalInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      operationType: pulumi.decodeOptionalInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
