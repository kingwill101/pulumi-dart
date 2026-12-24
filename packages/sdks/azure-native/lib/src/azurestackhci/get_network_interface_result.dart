// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'interface_dnssettings_response.dart';
import 'ipconfiguration_response.dart';
import 'network_interface_status_response.dart';
import 'network_security_group_arm_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNetworkInterface.
class GetNetworkInterfaceResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Boolean indicating whether this is a existing local network interface or if one should be created.
  final bool? createFromLocal;

  /// DNS Settings for the interface
  final InterfaceDNSSettingsResponse? dnsSettings;

  /// The extendedLocation of the resource.
  final ExtendedLocationResponse? extendedLocation;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// IPConfigurations - A list of IPConfigurations of the network interface.
  final List<IPConfigurationResponse>? ipConfigurations;

  /// The geo-location where the resource lives
  final String? location;

  /// MacAddress - The MAC address of the network interface.
  final String? macAddress;

  /// The name of the resource
  final String? name;

  /// NetworkSecurityGroup - Network Security Group attached to the network interface.
  final NetworkSecurityGroupArmReferenceResponse? networkSecurityGroup;

  /// Provisioning state of the network interface.
  final String? provisioningState;

  /// The observed state of network interfaces
  final NetworkInterfaceStatusResponse? status;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetNetworkInterfaceResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [createFromLocal] Boolean indicating whether this is a existing local network interface or if one should be created.
  /// [dnsSettings] DNS Settings for the interface
  /// [extendedLocation] The extendedLocation of the resource.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [ipConfigurations] IPConfigurations - A list of IPConfigurations of the network interface.
  /// [location] The geo-location where the resource lives
  /// [macAddress] MacAddress - The MAC address of the network interface.
  /// [name] The name of the resource
  /// [networkSecurityGroup] NetworkSecurityGroup - Network Security Group attached to the network interface.
  /// [provisioningState] Provisioning state of the network interface.
  /// [status] The observed state of network interfaces
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    bool? createFromLocal,
    this.dnsSettings,
    this.extendedLocation,
    this.id,
    this.ipConfigurations,
    this.location,
    this.macAddress,
    this.name,
    this.networkSecurityGroup,
    this.provisioningState,
    this.status,
    this.systemData,
    this.tags,
    this.type,
  }) : createFromLocal = createFromLocal ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createFromLocal': ?createFromLocal,
      'dnsSettings': ?dnsSettings?.toMap(),
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'ipConfigurations': ?switch (ipConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            IPConfigurationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'macAddress': ?macAddress,
      'name': ?name,
      'networkSecurityGroup': ?networkSecurityGroup?.toMap(),
      'provisioningState': ?provisioningState,
      'status': ?status?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createFromLocal: pulumi.decodeOptional(
        map['createFromLocal'],
        pulumi.decodeBool,
      ),
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        InterfaceDNSSettingsResponse.fromMap,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptional(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, IPConfigurationResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      macAddress: pulumi.decodeOptional(map['macAddress'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkSecurityGroup: pulumi.decodeNullableObject(
        map['networkSecurityGroup'],
        NetworkSecurityGroupArmReferenceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        NetworkInterfaceStatusResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
