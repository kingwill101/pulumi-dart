// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_authorization.dart';
import 'application_definition_artifact.dart';
import 'application_deployment_policy.dart';
import 'application_lock_level.dart';
import 'application_management_policy.dart';
import 'application_notification_policy.dart';
import 'application_package_locking_policy_definition.dart';
import 'application_policy.dart';
import 'sku.dart';

/// {@template pulumi_solutions_application_definition_args_doc}
/// The set of arguments for ApplicationDefinition.
/// {@endtemplate}
/// {@macro pulumi_solutions_application_definition_args_doc}
class const ApplicationDefinitionArgs({
  /// The name of the managed application definition.
  final pulumi.Input<String?>? applicationDefinitionName,

  /// The collection of managed application artifacts. The portal will use the files specified as artifacts to construct the user experience of creating a managed application from a managed application definition.
  final pulumi.Input<List<ApplicationDefinitionArtifact>?>? artifacts,

  /// The managed application provider authorizations.
  final pulumi.Input<List<ApplicationAuthorization>?>? authorizations,

  /// The createUiDefinition json for the backing template with Microsoft.Solutions/applications resource. It can be a JObject or well-formed JSON string.
  final pulumi.Input<dynamic>? createUiDefinition,

  /// The managed application deployment policy.
  final pulumi.Input<ApplicationDeploymentPolicy?>? deploymentPolicy,

  /// The managed application definition description.
  final pulumi.Input<String?>? description,

  /// The managed application definition display name.
  final pulumi.Input<String?>? displayName,

  /// A value indicating whether the package is enabled or not.
  final pulumi.Input<bool?>? isEnabled,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// The managed application lock level.
  required final pulumi.Input<ApplicationLockLevel> lockLevel,

  /// The managed application locking policy.
  final pulumi.Input<ApplicationPackageLockingPolicyDefinition?>? lockingPolicy,

  /// The inline main template json which has resources to be provisioned. It can be a JObject or well-formed JSON string.
  final pulumi.Input<dynamic>? mainTemplate,

  /// ID of the resource that manages this resource.
  final pulumi.Input<String?>? managedBy,

  /// The managed application management policy that determines publisher's access to the managed resource group.
  final pulumi.Input<ApplicationManagementPolicy?>? managementPolicy,

  /// The managed application notification policy.
  final pulumi.Input<ApplicationNotificationPolicy?>? notificationPolicy,

  /// The managed application definition package file Uri. Use this element
  final pulumi.Input<String?>? packageFileUri,

  /// The managed application provider policies.
  final pulumi.Input<List<ApplicationPolicy>?>? policies,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU of the resource.
  final pulumi.Input<Sku?>? sku,

  /// The storage account id for bring your own storage scenario.
  final pulumi.Input<String?>? storageAccountId,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDefinitionName': ?applicationDefinitionName,
      'artifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDefinitionArtifact>,
            List<Map<String, dynamic>>
          >(
            artifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDefinitionArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createUiDefinition': ?createUiDefinition,
      'deploymentPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationDeploymentPolicy,
            Map<String, dynamic>
          >(deploymentPolicy, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'isEnabled': ?isEnabled,
      'location': ?location,
      'lockLevel': pulumi.Input.mapInputValue<ApplicationLockLevel, String>(
        lockLevel,
        (value) => value.wireValue,
      ),
      'lockingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationPackageLockingPolicyDefinition,
            Map<String, dynamic>
          >(lockingPolicy, (value) => value.toMap()),
      'mainTemplate': ?mainTemplate,
      'managedBy': ?managedBy,
      'managementPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationManagementPolicy,
            Map<String, dynamic>
          >(managementPolicy, (value) => value.toMap()),
      'notificationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationNotificationPolicy,
            Map<String, dynamic>
          >(notificationPolicy, (value) => value.toMap()),
      'packageFileUri': ?packageFileUri,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDefinitionName: pulumi.decodeOptionalInput(
        map['applicationDefinitionName'],
        pulumi.decodeString,
      ),
      artifacts: pulumi.decodeOptionalInput(
        map['artifacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDefinitionArtifact.fromMap,
        ),
      ),
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) =>
            pulumi.decodeObjectList(value, ApplicationAuthorization.fromMap),
      ),
      createUiDefinition: pulumi.decodeOptionalInput(
        map['createUiDefinition'],
        (value) => value,
      ),
      deploymentPolicy: pulumi.decodeOptionalObjectInput(
        map['deploymentPolicy'],
        ApplicationDeploymentPolicy.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockLevel: pulumi.decodeEnumInput(
        map['lockLevel'],
        ApplicationLockLevel.fromValue,
      ),
      lockingPolicy: pulumi.decodeOptionalObjectInput(
        map['lockingPolicy'],
        ApplicationPackageLockingPolicyDefinition.fromMap,
      ),
      mainTemplate: pulumi.decodeOptionalInput(
        map['mainTemplate'],
        (value) => value,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      managementPolicy: pulumi.decodeOptionalObjectInput(
        map['managementPolicy'],
        ApplicationManagementPolicy.fromMap,
      ),
      notificationPolicy: pulumi.decodeOptionalObjectInput(
        map['notificationPolicy'],
        ApplicationNotificationPolicy.fromMap,
      ),
      packageFileUri: pulumi.decodeOptionalInput(
        map['packageFileUri'],
        pulumi.decodeString,
      ),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, ApplicationPolicy.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
