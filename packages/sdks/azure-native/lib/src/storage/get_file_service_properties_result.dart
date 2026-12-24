// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_rules_response.dart';
import 'delete_retention_policy_response.dart';
import 'protocol_settings_response.dart';
import 'sku_response.dart';

/// Result data returned by getFileServiceProperties.
class const GetFileServicePropertiesResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Specifies CORS rules for the File service. You can include up to five CorsRule elements in the request. If no CorsRule elements are included in the request body, all CORS rules will be deleted, and CORS will be disabled for the File service.
  final CorsRulesResponse? cors,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Protocol settings for file service
  final ProtocolSettingsResponse? protocolSettings,

  /// The file service properties for share soft delete.
  final DeleteRetentionPolicyResponse? shareDeleteRetentionPolicy,

  /// Sku name and tier.
  final SkuResponse? sku,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cors': ?cors?.toMap(),
      'id': ?id,
      'name': ?name,
      'protocolSettings': ?protocolSettings?.toMap(),
      'shareDeleteRetentionPolicy': ?shareDeleteRetentionPolicy?.toMap(),
      'sku': ?sku?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeNullableObject(map['cors'], CorsRulesResponse.fromMap),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protocolSettings: pulumi.decodeNullableObject(
        map['protocolSettings'],
        ProtocolSettingsResponse.fromMap,
      ),
      shareDeleteRetentionPolicy: pulumi.decodeNullableObject(
        map['shareDeleteRetentionPolicy'],
        DeleteRetentionPolicyResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
