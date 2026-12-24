// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSchemaValidationSettings.
class const GetSchemaValidationSettingsResult({
  /// The default mitigation action used
  final String? validationDefaultMitigationAction,
  final String? validationOverrideMitigationAction,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'validationDefaultMitigationAction': ?validationDefaultMitigationAction,
      'validationOverrideMitigationAction': ?validationOverrideMitigationAction,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
