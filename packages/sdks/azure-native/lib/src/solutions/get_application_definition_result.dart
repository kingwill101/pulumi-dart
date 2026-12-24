// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_authorization_response.dart';
import 'application_definition_artifact_response.dart';
import 'application_deployment_policy_response.dart';
import 'application_management_policy_response.dart';
import 'application_notification_policy_response.dart';
import 'application_package_locking_policy_definition_response.dart';
import 'application_policy_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApplicationDefinition.
class const GetApplicationDefinitionResult({
  /// The collection of managed application artifacts. The portal will use the files specified as artifacts to construct the user experience of creating a managed application from a managed application definition.
  final List<ApplicationDefinitionArtifactResponse>? artifacts,

  /// The managed application provider authorizations.
  final List<ApplicationAuthorizationResponse>? authorizations,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The createUiDefinition json for the backing template with Microsoft.Solutions/applications resource. It can be a JObject or well-formed JSON string.
  final dynamic createUiDefinition,

  /// The managed application deployment policy.
  final ApplicationDeploymentPolicyResponse? deploymentPolicy,

  /// The managed application definition description.
  final String? description,

  /// The managed application definition display name.
  final String? displayName,

  /// Resource ID
  final String? id,

  /// A value indicating whether the package is enabled or not.
  final bool? isEnabled,

  /// Resource location
  final String? location,

  /// The managed application lock level.
  final String? lockLevel,

  /// The managed application locking policy.
  final ApplicationPackageLockingPolicyDefinitionResponse? lockingPolicy,

  /// The inline main template json which has resources to be provisioned. It can be a JObject or well-formed JSON string.
  final dynamic mainTemplate,

  /// ID of the resource that manages this resource.
  final String? managedBy,

  /// The managed application management policy that determines publisher's access to the managed resource group.
  final ApplicationManagementPolicyResponse? managementPolicy,

  /// Resource name
  final String? name,

  /// The managed application notification policy.
  final ApplicationNotificationPolicyResponse? notificationPolicy,

  /// The managed application definition package file Uri. Use this element
  final String? packageFileUri,

  /// The managed application provider policies.
  final List<ApplicationPolicyResponse>? policies,

  /// The SKU of the resource.
  final SkuResponse? sku,

  /// The storage account id for bring your own storage scenario.
  final String? storageAccountId,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifacts': ?switch (artifacts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationDefinitionArtifactResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'authorizations': ?switch (authorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationAuthorizationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'azureApiVersion': ?azureApiVersion,
      'createUiDefinition': ?createUiDefinition,
      'deploymentPolicy': ?deploymentPolicy?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'isEnabled': ?isEnabled,
      'location': ?location,
      'lockLevel': ?lockLevel,
      'lockingPolicy': ?lockingPolicy?.toMap(),
      'mainTemplate': ?mainTemplate,
      'managedBy': ?managedBy,
      'managementPolicy': ?managementPolicy?.toMap(),
      'name': ?name,
      'notificationPolicy': ?notificationPolicy?.toMap(),
      'packageFileUri': ?packageFileUri,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApplicationPolicyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
      'storageAccountId': ?storageAccountId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifacts: pulumi.decodeOptional(
        map['artifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDefinitionArtifactResponse.fromMap,
        ),
      ),
      authorizations: pulumi.decodeOptional(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationAuthorizationResponse.fromMap,
        ),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createUiDefinition: pulumi.decodeOptional(
        map['createUiDefinition'],
        (value) => value,
      ),
      deploymentPolicy: pulumi.decodeNullableObject(
        map['deploymentPolicy'],
        ApplicationDeploymentPolicyResponse.fromMap,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isEnabled: pulumi.decodeOptional(map['isEnabled'], pulumi.decodeBool),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      lockLevel: pulumi.decodeOptional(map['lockLevel'], pulumi.decodeString),
      lockingPolicy: pulumi.decodeNullableObject(
        map['lockingPolicy'],
        ApplicationPackageLockingPolicyDefinitionResponse.fromMap,
      ),
      mainTemplate: pulumi.decodeOptional(
        map['mainTemplate'],
        (value) => value,
      ),
      managedBy: pulumi.decodeOptional(map['managedBy'], pulumi.decodeString),
      managementPolicy: pulumi.decodeNullableObject(
        map['managementPolicy'],
        ApplicationManagementPolicyResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationPolicy: pulumi.decodeNullableObject(
        map['notificationPolicy'],
        ApplicationNotificationPolicyResponse.fromMap,
      ),
      packageFileUri: pulumi.decodeOptional(
        map['packageFileUri'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationPolicyResponse.fromMap),
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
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
