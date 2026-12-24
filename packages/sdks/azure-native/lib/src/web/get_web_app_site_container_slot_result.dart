// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_variable_response.dart';
import 'system_data_response.dart';
import 'volume_mount_response.dart';

/// Result data returned by getWebAppSiteContainerSlot.
class const GetWebAppSiteContainerSlotResult({
  /// Auth Type
  final String? authType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Created Time
  final String? createdTime,

  /// List of environment variables
  final List<EnvironmentVariableResponse>? environmentVariables,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Image Name
  final String? image,

  /// &lt;code&gt;true&lt;/code&gt; if all AppSettings and ConnectionStrings have to be passed to the container as environment variables; &lt;code&gt;false&lt;/code&gt; otherwise.
  final bool? inheritAppSettingsAndConnectionStrings,

  /// &lt;code&gt;true&lt;/code&gt; if the container is the main site container; &lt;code&gt;false&lt;/code&gt; otherwise.
  final bool? isMain,

  /// Kind of resource.
  final String? kind,

  /// Last Modified Time
  final String? lastModifiedTime,

  /// The name of the resource
  final String? name,

  /// Password Secret
  final String? passwordSecret,

  /// StartUp Command
  final String? startUpCommand,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Target Port
  final String? targetPort,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// UserManagedIdentity ClientId
  final String? userManagedIdentityClientId,

  /// User Name
  final String? userName,

  /// List of volume mounts
  final List<VolumeMountResponse>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': ?authType,
      'azureApiVersion': ?azureApiVersion,
      'createdTime': ?createdTime,
      'environmentVariables': ?switch (environmentVariables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EnvironmentVariableResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'image': ?image,
      'inheritAppSettingsAndConnectionStrings':
          ?inheritAppSettingsAndConnectionStrings,
      'isMain': ?isMain,
      'kind': ?kind,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'passwordSecret': ?passwordSecret,
      'startUpCommand': ?startUpCommand,
      'systemData': ?systemData?.toMap(),
      'targetPort': ?targetPort,
      'type': ?type,
      'userManagedIdentityClientId': ?userManagedIdentityClientId,
      'userName': ?userName,
      'volumeMounts': ?switch (volumeMounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<VolumeMountResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeOptional(map['authType'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptional(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVariableResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      inheritAppSettingsAndConnectionStrings: pulumi.decodeOptional(
        map['inheritAppSettingsAndConnectionStrings'],
        pulumi.decodeBool,
      ),
      isMain: pulumi.decodeOptional(map['isMain'], pulumi.decodeBool),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      passwordSecret: pulumi.decodeOptional(
        map['passwordSecret'],
        pulumi.decodeString,
      ),
      startUpCommand: pulumi.decodeOptional(
        map['startUpCommand'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetPort: pulumi.decodeOptional(map['targetPort'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userManagedIdentityClientId: pulumi.decodeOptional(
        map['userManagedIdentityClientId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
      volumeMounts: pulumi.decodeOptional(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMountResponse.fromMap),
      ),
    );
  }
}
