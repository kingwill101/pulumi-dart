// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_type.dart';
import 'environment_variable.dart';
import 'volume_mount.dart';

/// {@template pulumi_web_web_app_site_container_slot_args_doc}
/// The set of arguments for WebAppSiteContainerSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_site_container_slot_args_doc}
class const WebAppSiteContainerSlotArgs({
  /// Auth Type
  final pulumi.Input<AuthType?>? authType,

  /// Site Container Name
  final pulumi.Input<String?>? containerName,

  /// List of environment variables
  final pulumi.Input<List<EnvironmentVariable>?>? environmentVariables,

  /// Image Name
  required final pulumi.Input<String> image,

  /// &lt;code&gt;true&lt;/code&gt; if all AppSettings and ConnectionStrings have to be passed to the container as environment variables; &lt;code&gt;false&lt;/code&gt; otherwise.
  final pulumi.Input<bool?>? inheritAppSettingsAndConnectionStrings,

  /// &lt;code&gt;true&lt;/code&gt; if the container is the main site container; &lt;code&gt;false&lt;/code&gt; otherwise.
  required final pulumi.Input<bool> isMain,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Password Secret
  final pulumi.Input<String?>? passwordSecret,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get the Site Container for the production slot.
  required final pulumi.Input<String> slot,

  /// StartUp Command
  final pulumi.Input<String?>? startUpCommand,

  /// Target Port
  final pulumi.Input<String?>? targetPort,

  /// UserManagedIdentity ClientId
  final pulumi.Input<String?>? userManagedIdentityClientId,

  /// User Name
  final pulumi.Input<String?>? userName,

  /// List of volume mounts
  final pulumi.Input<List<VolumeMount>?>? volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType': ?pulumi.Input.mapOptionalInputValue<AuthType, String>(
        authType,
        (value) => value.wireValue,
      ),
      'containerName': ?containerName,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'inheritAppSettingsAndConnectionStrings':
          ?inheritAppSettingsAndConnectionStrings,
      'isMain': isMain,
      'kind': ?kind,
      'name': name,
      'passwordSecret': ?passwordSecret,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
      'startUpCommand': ?startUpCommand,
      'targetPort': ?targetPort,
      'userManagedIdentityClientId': ?userManagedIdentityClientId,
      'userName': ?userName,
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<VolumeMount, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeEnumOptionalInput(
        map['authType'],
        AuthType.fromValue,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      inheritAppSettingsAndConnectionStrings: pulumi.decodeOptionalInput(
        map['inheritAppSettingsAndConnectionStrings'],
        pulumi.decodeBool,
      ),
      isMain: pulumi.decodeInput(map['isMain'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      passwordSecret: pulumi.decodeOptionalInput(
        map['passwordSecret'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      startUpCommand: pulumi.decodeOptionalInput(
        map['startUpCommand'],
        pulumi.decodeString,
      ),
      targetPort: pulumi.decodeOptionalInput(
        map['targetPort'],
        pulumi.decodeString,
      ),
      userManagedIdentityClientId: pulumi.decodeOptionalInput(
        map['userManagedIdentityClientId'],
        pulumi.decodeString,
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMount.fromMap),
      ),
    );
  }
}
