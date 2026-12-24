// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiShieldSchemaValidationSettings.
class const GetApiShieldSchemaValidationSettingsResult({
  /// Identifier.
  final String? id,

  /// The default mitigation action used when there is no mitigation action defined on the operation
  final String? validationDefaultMitigationAction,
  final String? validationOverrideMitigationAction,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'validationDefaultMitigationAction': ?validationDefaultMitigationAction,
      'validationOverrideMitigationAction': ?validationOverrideMitigationAction,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      validationDefaultMitigationAction: pulumi.decodeOptional(
        map['validationDefaultMitigationAction'],
        pulumi.decodeString,
      ),
      validationOverrideMitigationAction: pulumi.decodeOptional(
        map['validationOverrideMitigationAction'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
