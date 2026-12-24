// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_schema_validation_operation_settings_schema_validation_operation_settings_args_doc}
/// The set of arguments for SchemaValidationOperationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_schema_validation_operation_settings_schema_validation_operation_settings_args_doc}
class const SchemaValidationOperationSettingsArgs({
  /// When set, this applies a mitigation action to this operation
  ///
  /// - `"log"` - log request when request does not conform to schema for this operation
  /// - `"block"` - deny access to the site when request does not conform to schema for this operation
  /// - `"none"` - will skip mitigation for this operation
  /// - `null` - clears any mitigation action
  /// Available values: "log", "block", "none".
  required final pulumi.Input<String> mitigationAction,

  /// UUID.
  required final pulumi.Input<String> operationId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mitigationAction': mitigationAction,
      'operationId': operationId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mitigationAction: pulumi.decodeInput(
        map['mitigationAction'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
