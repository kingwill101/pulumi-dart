// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_container_template.dart';
import 'dynamic_pool_configuration.dart';
import 'managed_identity_setting.dart';
import 'managed_service_identity.dart';
import 'scale_configuration.dart';
import 'session_network_configuration.dart';
import 'session_pool_secret.dart';

/// {@template pulumi_app_container_apps_session_pool_args_doc}
/// The set of arguments for ContainerAppsSessionPool.
/// {@endtemplate}
/// {@macro pulumi_app_container_apps_session_pool_args_doc}
class const ContainerAppsSessionPoolArgs({
  /// The container type of the sessions.
  final pulumi.Input<dynamic>? containerType,

  /// The custom container configuration if the containerType is CustomContainer.
  final pulumi.Input<CustomContainerTemplate?>? customContainerTemplate,

  /// The pool configuration if the poolManagementType is dynamic.
  final pulumi.Input<DynamicPoolConfiguration?>? dynamicPoolConfiguration,

  /// Resource ID of the session pool's environment.
  final pulumi.Input<String?>? environmentId,

  /// Managed identities needed by a session pool to interact with other Azure services to not maintain any secrets or credentials in code.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Optional settings for a Managed Identity that is assigned to the Session pool.
  final pulumi.Input<List<ManagedIdentitySetting>?>? managedIdentitySettings,

  /// The pool management type of the session pool.
  final pulumi.Input<dynamic>? poolManagementType,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The scale configuration of the session pool.
  final pulumi.Input<ScaleConfiguration?>? scaleConfiguration,

  /// The secrets of the session pool.
  final pulumi.Input<List<SessionPoolSecret>?>? secrets,

  /// The network configuration of the sessions in the session pool.
  final pulumi.Input<SessionNetworkConfiguration?>? sessionNetworkConfiguration,

  /// Name of the session pool.
  final pulumi.Input<String?>? sessionPoolName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerType': ?containerType,
      'customContainerTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            CustomContainerTemplate,
            Map<String, dynamic>
          >(customContainerTemplate, (value) => value.toMap()),
      'dynamicPoolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DynamicPoolConfiguration,
            Map<String, dynamic>
          >(dynamicPoolConfiguration, (value) => value.toMap()),
      'environmentId': ?environmentId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedIdentitySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedIdentitySetting>,
            List<Map<String, dynamic>>
          >(
            managedIdentitySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedIdentitySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'poolManagementType': ?poolManagementType,
      'resourceGroupName': resourceGroupName,
      'scaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ScaleConfiguration,
            Map<String, dynamic>
          >(scaleConfiguration, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<SessionPoolSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  SessionPoolSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sessionNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SessionNetworkConfiguration,
            Map<String, dynamic>
          >(sessionNetworkConfiguration, (value) => value.toMap()),
      'sessionPoolName': ?sessionPoolName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerType: pulumi.decodeOptionalInput(
        map['containerType'],
        (value) => value,
      ),
      customContainerTemplate: pulumi.decodeOptionalObjectInput(
        map['customContainerTemplate'],
        CustomContainerTemplate.fromMap,
      ),
      dynamicPoolConfiguration: pulumi.decodeOptionalObjectInput(
        map['dynamicPoolConfiguration'],
        DynamicPoolConfiguration.fromMap,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedIdentitySettings: pulumi.decodeOptionalInput(
        map['managedIdentitySettings'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedIdentitySetting.fromMap),
      ),
      poolManagementType: pulumi.decodeOptionalInput(
        map['poolManagementType'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['scaleConfiguration'],
        ScaleConfiguration.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, SessionPoolSecret.fromMap),
      ),
      sessionNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['sessionNetworkConfiguration'],
        SessionNetworkConfiguration.fromMap,
      ),
      sessionPoolName: pulumi.decodeOptionalInput(
        map['sessionPoolName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
