// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by listWebAppPublishingCredentialsSlot.
class const ListWebAppPublishingCredentialsSlotResult({
  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// The name of the resource
  final String? name,

  /// Password used for publishing.
  final String? publishingPassword,

  /// Password hash used for publishing.
  final String? publishingPasswordHash,

  /// Password hash salt used for publishing.
  final String? publishingPasswordHashSalt,

  /// Username used for publishing.
  final String? publishingUserName,

  /// Url of SCM site.
  final String? scmUri,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'publishingPassword': ?publishingPassword,
      'publishingPasswordHash': ?publishingPasswordHash,
      'publishingPasswordHashSalt': ?publishingPasswordHashSalt,
      'publishingUserName': ?publishingUserName,
      'scmUri': ?scmUri,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publishingPassword: pulumi.decodeOptional(
        map['publishingPassword'],
        pulumi.decodeString,
      ),
      publishingPasswordHash: pulumi.decodeOptional(
        map['publishingPasswordHash'],
        pulumi.decodeString,
      ),
      publishingPasswordHashSalt: pulumi.decodeOptional(
        map['publishingPasswordHashSalt'],
        pulumi.decodeString,
      ),
      publishingUserName: pulumi.decodeOptional(
        map['publishingUserName'],
        pulumi.decodeString,
      ),
      scmUri: pulumi.decodeOptional(map['scmUri'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
