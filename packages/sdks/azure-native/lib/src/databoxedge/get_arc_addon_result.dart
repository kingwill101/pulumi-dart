// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getArcAddon.
class const GetArcAddonResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Host OS supported by the Arc addon.
  final String? hostPlatform,

  /// Platform where the runtime is hosted.
  final String? hostPlatformType,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Addon type.
  /// Expected value is 'ArcForKubernetes'.
  final String? kind,

  /// The object name.
  final String? name,

  /// Addon Provisioning State
  final String? provisioningState,

  /// Arc resource group name
  final String? resourceGroupName,

  /// Arc resource location
  final String? resourceLocation,

  /// Arc resource Name
  final String? resourceName,

  /// Arc resource subscription Id
  final String? subscriptionId,

  /// Metadata pertaining to creation and last modification of Addon
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,

  /// Arc resource version
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'hostPlatform': ?hostPlatform,
      'hostPlatformType': ?hostPlatformType,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGroupName': ?resourceGroupName,
      'resourceLocation': ?resourceLocation,
      'resourceName': ?resourceName,
      'subscriptionId': ?subscriptionId,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      hostPlatform: pulumi.decodeOptional(
        map['hostPlatform'],
        pulumi.decodeString,
      ),
      hostPlatformType: pulumi.decodeOptional(
        map['hostPlatformType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceLocation: pulumi.decodeOptional(
        map['resourceLocation'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptional(
        map['resourceName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
