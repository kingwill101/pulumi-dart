// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getCacheRule.
class const GetCacheRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The creation date of the cache rule.
  final String? creationDate,

  /// The ARM resource ID of the credential store which is associated with the cache rule.
  final String? credentialSetResourceId,

  /// The resource ID.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Source repository pulled from upstream.
  final String? sourceRepository,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Target repository specified in docker pull command.
  /// Eg: docker pull myregistry.azurecr.io/{targetRepository}:{tag}
  final String? targetRepository,

  /// The type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creationDate': ?creationDate,
      'credentialSetResourceId': ?credentialSetResourceId,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceRepository': ?sourceRepository,
      'systemData': ?systemData?.toMap(),
      'targetRepository': ?targetRepository,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      credentialSetResourceId: pulumi.decodeOptional(
        map['credentialSetResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceRepository: pulumi.decodeOptional(
        map['sourceRepository'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetRepository: pulumi.decodeOptional(
        map['targetRepository'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
