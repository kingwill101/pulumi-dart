// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_connector_rules_parameters.dart';

/// Result data returned by getCloudConnectorRules.
class const GetCloudConnectorRulesResult({
  /// Cloud Provider type
  /// Available values: "aws*s3", "cloudflare*r2", "gcp*storage", "azure*storage", "ociStorage".
  final String? cloudConnectorRulesProvider,
  final String? description,
  final bool? enabled,
  final String? expression,

  /// Identifier.
  final String? id,

  /// Parameters of Cloud Connector Rule
  final GetCloudConnectorRulesParameters? parameters,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudConnectorRulesProvider': ?cloudConnectorRulesProvider,
      'description': ?description,
      'enabled': ?enabled,
      'expression': ?expression,
      'id': ?id,
      'parameters': ?parameters?.toMap(),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudConnectorRulesProvider: pulumi.decodeOptional(
        map['cloudConnectorRulesProvider'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeOptional(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeNullableObject(
        map['parameters'],
        GetCloudConnectorRulesParameters.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
