// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_hub_dps_ip_filter_rule.dart';
import 'iot_hub_dps_linked_hub.dart';
import 'iot_hub_dps_sku.dart';

/// Input properties used for looking up and filtering IotHubDps resources.
class const IotHubDpsState({
  /// The allocation policy of the IoT Device Provisioning Service (`Hashed`, `GeoLatency` or `Static`). Defaults to `Hashed`.
  final pulumi.Input<String?>? allocationPolicy,

  /// Specifies if the IoT Device Provisioning Service has data residency enabled, removing the cross geo-pair disaster recovery. Defaults to `false`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? dataResidencyEnabled,

  /// The device endpoint of the IoT Device Provisioning Service.
  final pulumi.Input<String?>? deviceProvisioningHostName,

  /// The unique identifier of the IoT Device Provisioning Service.
  final pulumi.Input<String?>? idScope,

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
  final pulumi.Input<String?>? resourceGroupName,

  /// The service endpoint of the IoT Device Provisioning Service.
  final pulumi.Input<String?>? serviceOperationsHostName,

  /// A `sku` block as defined below.
  final pulumi.Input<IotHubDpsSku?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPolicy': ?allocationPolicy,
      'dataResidencyEnabled': ?dataResidencyEnabled,
      'deviceProvisioningHostName': ?deviceProvisioningHostName,
      'idScope': ?idScope,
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
      'resourceGroupName': ?resourceGroupName,
      'serviceOperationsHostName': ?serviceOperationsHostName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            IotHubDpsSku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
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
      deviceProvisioningHostName: pulumi.decodeOptionalInput(
        map['deviceProvisioningHostName'],
        pulumi.decodeString,
      ),
      idScope: pulumi.decodeOptionalInput(map['idScope'], pulumi.decodeString),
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
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceOperationsHostName: pulumi.decodeOptionalInput(
        map['serviceOperationsHostName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], IotHubDpsSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
