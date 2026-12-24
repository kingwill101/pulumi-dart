// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_app_custom_persistent_disk.dart';
import 'spring_cloud_app_identity.dart';
import 'spring_cloud_app_ingress_settings.dart';
import 'spring_cloud_app_persistent_disk.dart';

/// {@template pulumi_appplatform_spring_cloud_app_spring_cloud_app_args_doc}
/// The set of arguments for SpringCloudApp.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_app_spring_cloud_app_args_doc}
class const SpringCloudAppArgs({
  /// A JSON object that contains the addon configurations of the Spring Cloud Service.
  final pulumi.Input<String?>? addonJson,

  /// A `customPersistentDisk` block as defined below.
  final pulumi.Input<List<SpringCloudAppCustomPersistentDisk>?>?
  customPersistentDisks,

  /// Is only HTTPS allowed? Defaults to `false`.
  final pulumi.Input<bool?>? httpsOnly,

  /// An `identity` block as defined below.
  final pulumi.Input<SpringCloudAppIdentity?>? identity,

  /// An `ingressSettings` block as defined below.
  final pulumi.Input<SpringCloudAppIngressSettings?>? ingressSettings,

  /// Does the Spring Cloud Application have public endpoint? Defaults to `false`.
  final pulumi.Input<bool?>? isPublic,

  /// Specifies the name of the Spring Cloud Application. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An `persistentDisk` block as defined below.
  final pulumi.Input<SpringCloudAppPersistentDisk?>? persistentDisk,

  /// Should the App in vnet injection instance exposes endpoint which could be accessed from Internet?
  final pulumi.Input<bool?>? publicEndpointEnabled,

  /// Specifies the name of the resource group in which to create the Spring Cloud Application. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the name of the Spring Cloud Service resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> serviceName,

  /// Is End to End TLS Enabled? Defaults to `false`.
  final pulumi.Input<bool?>? tlsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonJson': ?addonJson,
      'customPersistentDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<SpringCloudAppCustomPersistentDisk>,
            List<Map<String, dynamic>>
          >(
            customPersistentDisks,
            (value) =>
                pulumi.Input.encodeList<
                  SpringCloudAppCustomPersistentDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'httpsOnly': ?httpsOnly,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudAppIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ingressSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudAppIngressSettings,
            Map<String, dynamic>
          >(ingressSettings, (value) => value.toMap()),
      'isPublic': ?isPublic,
      'name': ?name,
      'persistentDisk':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudAppPersistentDisk,
            Map<String, dynamic>
          >(persistentDisk, (value) => value.toMap()),
      'publicEndpointEnabled': ?publicEndpointEnabled,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'tlsEnabled': ?tlsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonJson: pulumi.decodeOptionalInput(
        map['addonJson'],
        pulumi.decodeString,
      ),
      customPersistentDisks: pulumi.decodeOptionalInput(
        map['customPersistentDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          SpringCloudAppCustomPersistentDisk.fromMap,
        ),
      ),
      httpsOnly: pulumi.decodeOptionalInput(
        map['httpsOnly'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SpringCloudAppIdentity.fromMap,
      ),
      ingressSettings: pulumi.decodeOptionalObjectInput(
        map['ingressSettings'],
        SpringCloudAppIngressSettings.fromMap,
      ),
      isPublic: pulumi.decodeOptionalInput(map['isPublic'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      persistentDisk: pulumi.decodeOptionalObjectInput(
        map['persistentDisk'],
        SpringCloudAppPersistentDisk.fromMap,
      ),
      publicEndpointEnabled: pulumi.decodeOptionalInput(
        map['publicEndpointEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      tlsEnabled: pulumi.decodeOptionalInput(
        map['tlsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
