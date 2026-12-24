// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getNotificationHubAuthorizationRule.
class const GetNotificationHubAuthorizationRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets a string that describes the claim type
  final String? claimType,

  /// Gets a string that describes the claim value
  final String? claimValue,

  /// Gets the created time for this rule
  final String? createdTime,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Gets a string that describes the authorization rule.
  final String? keyName,
  final String? location,

  /// Gets the last modified time for this rule
  final String? modifiedTime,

  /// The name of the resource
  final String? name,

  /// Gets a base64-encoded 256-bit primary key for signing and
  /// validating the SAS token.
  final String? primaryKey,

  /// Gets the revision number for the rule
  final int? revision,

  /// Gets or sets the rights associated with the rule.
  final List<String>? rights,

  /// Gets a base64-encoded 256-bit primary key for signing and
  /// validating the SAS token.
  final String? secondaryKey,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'claimType': ?claimType,
      'claimValue': ?claimValue,
      'createdTime': ?createdTime,
      'id': ?id,
      'keyName': ?keyName,
      'location': ?location,
      'modifiedTime': ?modifiedTime,
      'name': ?name,
      'primaryKey': ?primaryKey,
      'revision': ?revision,
      'rights': ?rights,
      'secondaryKey': ?secondaryKey,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      claimType: pulumi.decodeOptional(map['claimType'], pulumi.decodeString),
      claimValue: pulumi.decodeOptional(map['claimValue'], pulumi.decodeString),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyName: pulumi.decodeOptional(map['keyName'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      modifiedTime: pulumi.decodeOptional(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeInt),
      rights: pulumi.decodeOptional(
        map['rights'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
