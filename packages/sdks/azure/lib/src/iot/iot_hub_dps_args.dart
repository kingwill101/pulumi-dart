// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_hub_dps_ip_filter_rule.dart';
import 'iot_hub_dps_linked_hub.dart';
import 'iot_hub_dps_sku.dart';

/// {@template pulumi_iot_iot_hub_dps_iot_hub_dps_args_doc}
/// The set of arguments for IotHubDps.
/// {@endtemplate}
/// {@macro pulumi_iot_iot_hub_dps_iot_hub_dps_args_doc}
class const IotHubDpsArgs({
  /// The allocation policy of the IoT Device Provisioning Service (`Hashed`, `GeoLatency` or `Static`). Defaults to `Hashed`.
  final pulumi.Input<String?>? allocationPolicy,

  /// Specifies if the IoT Device Provisioning Service has data residency enabled, removing the cross geo-pair disaster recovery. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? dataResidencyEnabled,

  /// An `ipFilterRule` block as defined below.
  final pulumi.Input<List<IotHubDpsIpFilterRule>?>? ipFilterRules,

  /// A `linkedHub` block as defined below.
  final pulumi.Input<List<IotHubDpsLinkedHub>?>? linkedHubs,

  /// Specifies the supported Azure location where the resource has to be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Iot Device Provisioning Service resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Whether requests from Public Network are allowed. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group under which the Iot Device Provisioning Service resource has to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `sku` block as defined below.
  required final pulumi.Input<IotHubDpsSku> sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPolicy': ?allocationPolicy,
      'dataResidencyEnabled': ?dataResidencyEnabled,
      'ipFilterRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<IotHubDpsIpFilterRule>,
            List<Map<String, dynamic>>
          >(
            ipFilterRules,
            (value) =>
                pulumi.Input.encodeList<
                  IotHubDpsIpFilterRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'linkedHubs':
          ?pulumi.Input.mapOptionalInputValue<
            List<IotHubDpsLinkedHub>,
            List<Map<String, dynamic>>
          >(
            linkedHubs,
            (value) =>
                pulumi.Input.encodeList<
                  IotHubDpsLinkedHub,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'sku': pulumi.Input.mapInputValue<IotHubDpsSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPolicy: pulumi.decodeOptionalInput(
        map['allocationPolicy'],
        pulumi.decodeString,
      ),
      dataResidencyEnabled: pulumi.decodeOptionalInput(
        map['dataResidencyEnabled'],
        pulumi.decodeBool,
      ),
      ipFilterRules: pulumi.decodeOptionalInput(
        map['ipFilterRules'],
        (value) =>
            pulumi.decodeObjectList(value, IotHubDpsIpFilterRule.fromMap),
      ),
      linkedHubs: pulumi.decodeOptionalInput(
        map['linkedHubs'],
        (value) => pulumi.decodeObjectList(value, IotHubDpsLinkedHub.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], IotHubDpsSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
