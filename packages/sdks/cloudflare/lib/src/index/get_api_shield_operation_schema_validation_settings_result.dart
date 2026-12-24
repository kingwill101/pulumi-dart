// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getApiShieldOperationSchemaValidationSettings.
class const GetApiShieldOperationSchemaValidationSettingsResult({
  final String? mitigationAction,
  final String? operationId,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mitigationAction': ?mitigationAction,
      'operationId': ?operationId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mitigationAction: pulumi.decodeOptional(
        map['mitigationAction'],
        pulumi.decodeString,
      ),
      operationId: pulumi.decodeOptional(
        map['operationId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
