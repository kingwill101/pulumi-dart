// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_properties_response.dart';
import 'principal_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoleManagementPolicy.
class const GetRoleManagementPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The role management policy description.
  final String? description,

  /// The role management policy display name.
  final String? displayName,

  /// The readonly computed rule applied to the policy.
  final List<dynamic>? effectiveRules,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The role management policy is default policy.
  final bool? isOrganizationDefault,

  /// The name of the entity last modified it
  final PrincipalResponse? lastModifiedBy,

  /// The last modified date time.
  final String? lastModifiedDateTime,

  /// The name of the resource
  final String? name,

  /// Additional properties of scope
  final PolicyPropertiesResponse? policyProperties,

  /// The rule applied to the policy.
  final List<dynamic>? rules,

  /// The role management policy scope.
  final String? scope,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveRules': ?effectiveRules,
      'id': ?id,
      'isOrganizationDefault': ?isOrganizationDefault,
      'lastModifiedBy': ?lastModifiedBy?.toMap(),
      'lastModifiedDateTime': ?lastModifiedDateTime,
      'name': ?name,
      'policyProperties': ?policyProperties?.toMap(),
      'rules': ?rules,
      'scope': ?scope,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveRules: pulumi.decodeOptional(
        map['effectiveRules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isOrganizationDefault: pulumi.decodeOptional(
        map['isOrganizationDefault'],
        pulumi.decodeBool,
      ),
      lastModifiedBy: pulumi.decodeNullableObject(
        map['lastModifiedBy'],
        PrincipalResponse.fromMap,
      ),
      lastModifiedDateTime: pulumi.decodeOptional(
        map['lastModifiedDateTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyProperties: pulumi.decodeNullableObject(
        map['policyProperties'],
        PolicyPropertiesResponse.fromMap,
      ),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
