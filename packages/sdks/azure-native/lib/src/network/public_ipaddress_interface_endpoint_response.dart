// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ddos_settings_interface_endpoint_response.dart';
import 'ip_tag_response.dart';
import 'ipconfiguration_response.dart';
import 'public_ipaddress_dns_settings_interface_endpoint_response.dart';
import 'public_ipaddress_sku_interface_endpoint_response.dart';
import 'sub_resource_response.dart';

/// Public IP address resource.
class const PublicIPAddressInterfaceEndpointResponse({
  /// The DDoS protection custom policy associated with the public IP address.
  final pulumi.Input<DdosSettingsInterfaceEndpointResponse?>? ddosSettings,

  /// The FQDN of the DNS record associated with the public IP address.
  final pulumi.Input<PublicIPAddressDnsSettingsInterfaceEndpointResponse?>?
  dnsSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  final pulumi.Input<String?>? etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The idle timeout of the public IP address.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The IP address associated with the public IP address resource.
  final pulumi.Input<String?>? ipAddress,

  /// The IP configuration associated with the public IP address.
  required final pulumi.Input<IPConfigurationResponse> ipConfiguration,

  /// The list of tags associated with the public IP address.
  final pulumi.Input<List<IpTagResponse>?>? ipTags,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The provisioning state of the PublicIP resource. Possible values are: 'Updating', 'Deleting', and 'Failed'.
  final pulumi.Input<String?>? provisioningState,

  /// The public IP address version.
  final pulumi.Input<String?>? publicIPAddressVersion,

  /// The public IP address allocation method.
  final pulumi.Input<String?>? publicIPAllocationMethod,

  /// The Public IP Prefix this Public IP Address should be allocated from.
  final pulumi.Input<SubResourceResponse?>? publicIPPrefix,

  /// The resource GUID property of the public IP resource.
  final pulumi.Input<String?>? resourceGuid,

  /// The public IP address SKU.
  final pulumi.Input<PublicIPAddressSkuInterfaceEndpointResponse?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,

  /// A list of availability zones denoting the IP allocated for the resource needs to come from.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ddosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DdosSettingsInterfaceEndpointResponse,
            Map<String, dynamic>
          >(ddosSettings, (value) => value.toMap()),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressDnsSettingsInterfaceEndpointResponse,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'etag': ?etag,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'ipAddress': ?ipAddress,
      'ipConfiguration':
          pulumi.Input.mapInputValue<
            IPConfigurationResponse,
            Map<String, dynamic>
          >(ipConfiguration, (value) => value.toMap()),
      'ipTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpTagResponse>,
            List<Map<String, dynamic>>
          >(
            ipTags,
            (value) =>
                pulumi.Input.encodeList<IpTagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'location': ?location,
      'name': name,
      'provisioningState': ?provisioningState,
      'publicIPAddressVersion': ?publicIPAddressVersion,
      'publicIPAllocationMethod': ?publicIPAllocationMethod,
      'publicIPPrefix':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(publicIPPrefix, (value) => value.toMap()),
      'resourceGuid': ?resourceGuid,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            PublicIPAddressSkuInterfaceEndpointResponse,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'type': type,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ddosSettings: pulumi.decodeOptionalObjectInput(
        map['ddosSettings'],
        DdosSettingsInterfaceEndpointResponse.fromMap,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        PublicIPAddressDnsSettingsInterfaceEndpointResponse.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipConfiguration: pulumi.decodeObjectInput(
        map['ipConfiguration'],
        IPConfigurationResponse.fromMap,
      ),
      ipTags: pulumi.decodeOptionalInput(
        map['ipTags'],
        (value) => pulumi.decodeObjectList(value, IpTagResponse.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPAddressVersion: pulumi.decodeOptionalInput(
        map['publicIPAddressVersion'],
        pulumi.decodeString,
      ),
      publicIPAllocationMethod: pulumi.decodeOptionalInput(
        map['publicIPAllocationMethod'],
        pulumi.decodeString,
      ),
      publicIPPrefix: pulumi.decodeOptionalObjectInput(
        map['publicIPPrefix'],
        SubResourceResponse.fromMap,
      ),
      resourceGuid: pulumi.decodeOptionalInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        PublicIPAddressSkuInterfaceEndpointResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
