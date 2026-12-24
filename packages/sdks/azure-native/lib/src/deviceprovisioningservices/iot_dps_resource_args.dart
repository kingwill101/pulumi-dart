// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_dps_properties_description.dart';
import 'iot_dps_sku_info.dart';
import 'managed_service_identity.dart';

/// {@template pulumi_deviceprovisioningservices_iot_dps_resource_args_doc}
/// The set of arguments for IotDpsResource.
/// {@endtemplate}
/// {@macro pulumi_deviceprovisioningservices_iot_dps_resource_args_doc}
class const IotDpsResourceArgs({
  /// The managed identities for a provisioning service.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// Service specific properties for a provisioning service
  required final pulumi.Input<IotDpsPropertiesDescription> properties,

  /// Name of provisioning service to create or update.
  final pulumi.Input<String?>? provisioningServiceName,

  /// Resource group identifier.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource group of the resource.
  final pulumi.Input<String?>? resourcegroup,

  /// Sku info for a provisioning Service.
  required final pulumi.Input<IotDpsSkuInfo> sku,

  /// The subscription id of the resource.
  final pulumi.Input<String?>? subscriptionid,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<
            IotDpsPropertiesDescription,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'provisioningServiceName': ?provisioningServiceName,
      'resourceGroupName': resourceGroupName,
      'resourcegroup': ?resourcegroup,
      'sku': pulumi.Input.mapInputValue<IotDpsSkuInfo, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'subscriptionid': ?subscriptionid,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        IotDpsPropertiesDescription.fromMap,
      ),
      provisioningServiceName: pulumi.decodeOptionalInput(
        map['provisioningServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourcegroup: pulumi.decodeOptionalInput(
        map['resourcegroup'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], IotDpsSkuInfo.fromMap),
      subscriptionid: pulumi.decodeOptionalInput(
        map['subscriptionid'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
