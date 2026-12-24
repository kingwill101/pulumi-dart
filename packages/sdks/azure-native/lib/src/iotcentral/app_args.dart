// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_sku_info.dart';
import 'network_rule_sets.dart';
import 'system_assigned_service_identity.dart';

/// {@template pulumi_iotcentral_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_iotcentral_app_args_doc}
class const AppArgs({
  /// The display name of the application.
  final pulumi.Input<String?>? displayName,

  /// The managed identities for the IoT Central application.
  final pulumi.Input<SystemAssignedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Network Rule Set Properties of this IoT Central application.
  final pulumi.Input<NetworkRuleSets?>? networkRuleSets,

  /// Whether requests from the public network are allowed.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// The name of the resource group that contains the IoT Central application.
  required final pulumi.Input<String> resourceGroupName,

  /// The ARM resource name of the IoT Central application.
  final pulumi.Input<String?>? resourceName,

  /// A valid instance SKU.
  required final pulumi.Input<AppSkuInfo> sku,

  /// The subdomain of the application.
  final pulumi.Input<String?>? subdomain,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the application template, which is a blueprint that defines the characteristics and behaviors of an application. Optional; if not specified, defaults to a blank blueprint and allows the application to be defined from scratch.
  final pulumi.Input<String?>? template,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemAssignedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'networkRuleSets':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkRuleSets,
            Map<String, dynamic>
          >(networkRuleSets, (value) => value.toMap()),
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'sku': pulumi.Input.mapInputValue<AppSkuInfo, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'subdomain': ?subdomain,
      'tags': ?tags,
      'template': ?template,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SystemAssignedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkRuleSets: pulumi.decodeOptionalObjectInput(
        map['networkRuleSets'],
        NetworkRuleSets.fromMap,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], AppSkuInfo.fromMap),
      subdomain: pulumi.decodeOptionalInput(
        map['subdomain'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptionalInput(
        map['template'],
        pulumi.decodeString,
      ),
    );
  }
}
