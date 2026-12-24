// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_api_shield_schema_validation_settings_api_shield_schema_validation_settings_args_doc}
/// The set of arguments for ApiShieldSchemaValidationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_api_shield_schema_validation_settings_api_shield_schema_validation_settings_args_doc}
class const ApiShieldSchemaValidationSettingsArgs({
  /// The default mitigation action used when there is no mitigation action defined on the operation
  required final pulumi.Input<String> validationDefaultMitigationAction,

  /// When set, this overrides both zone level and operation level mitigation actions.
  ///
  /// - `none` will skip running schema validation entirely for the request
  /// - `null` indicates that no override is in place
  ///
  /// To clear any override, use the special value `disableOverride` or `null`
  /// Available values: "none", "disableOverride".
  final pulumi.Input<String?>? validationOverrideMitigationAction,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validationDefaultMitigationAction': validationDefaultMitigationAction,
      'validationOverrideMitigationAction': ?validationOverrideMitigationAction,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validationDefaultMitigationAction: pulumi.decodeInput(
        map['validationDefaultMitigationAction'],
        pulumi.decodeString,
      ),
      validationOverrideMitigationAction: pulumi.decodeOptionalInput(
        map['validationOverrideMitigationAction'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
