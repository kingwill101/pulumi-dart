// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_api_shield_operation_schema_validation_settings_api_shield_operation_schema_validation_settings_args_doc}
/// The set of arguments for ApiShieldOperationSchemaValidationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_api_shield_operation_schema_validation_settings_api_shield_operation_schema_validation_settings_args_doc}
class const ApiShieldOperationSchemaValidationSettingsArgs({
  /// When set, this applies a mitigation action to this operation
  ///
  /// - `log` log request when request does not conform to schema for this operation
  /// - `block` deny access to the site when request does not conform to schema for this operation
  /// - `none` will skip mitigation for this operation
  /// - `null` indicates that no operation level mitigation is in place, see Zone Level Schema Validation Settings for mitigation action that will be applied
  /// Available values: "log", "block", "none".
  final pulumi.Input<String?>? mitigationAction,

  /// UUID.
  required final pulumi.Input<String> operationId,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mitigationAction': ?mitigationAction,
      'operationId': operationId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mitigationAction: pulumi.decodeOptionalInput(
        map['mitigationAction'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
