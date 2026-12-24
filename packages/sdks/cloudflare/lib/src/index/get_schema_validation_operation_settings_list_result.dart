// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSchemaValidationOperationSettingsListResult({
  /// When set, this applies a mitigation action to this operation which supersedes a global schema validation setting just for this operation
  ///
  /// - `"log"` - log request when request does not conform to schema for this operation
  /// - `"block"` - deny access to the site when request does not conform to schema for this operation
  /// - `"none"` - will skip mitigation for this operation
  /// Available values: "log", "block", "none".
  required final pulumi.Input<String> mitigationAction,

  /// UUID.
  required final pulumi.Input<String> operationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mitigationAction': mitigationAction,
      'operationId': operationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mitigationAction: pulumi.decodeInput(
        map['mitigationAction'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
    );
  }
}
