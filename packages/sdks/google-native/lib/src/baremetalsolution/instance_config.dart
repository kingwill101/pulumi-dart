// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_baremetalsolution_v2_logical_interface.dart';
import 'instance_config_network_config.dart';
import 'network_address.dart';

/// Configuration parameters for a new instance.
class const InstanceConfig({
  /// If true networks can be from different projects of the same vendor account.
  final pulumi.Input<bool?>? accountNetworksEnabled,

  /// Client network address. Filled if InstanceConfig.multivlan_config is false.
  final pulumi.Input<NetworkAddress?>? clientNetwork,

  /// Whether the instance should be provisioned with Hyperthreading enabled.
  final pulumi.Input<bool?>? hyperthreading,

  /// A transient unique identifier to idenfity an instance within an ProvisioningConfig request.
  final pulumi.Input<String?>? id,

  /// Instance type. [Available types](https://cloud.google.com/bare-metal/docs/bms-planning#server_configurations)
  final pulumi.Input<String?>? instanceType,

  /// List of logical interfaces for the instance. The number of logical interfaces will be the same as number of hardware bond/nic on the chosen network template. Filled if InstanceConfig.multivlan_config is true.
  final pulumi.Input<List<GoogleCloudBaremetalsolutionV2LogicalInterface>?>?
  logicalInterfaces,

  /// The name of the instance config.
  final pulumi.Input<String?>? name,

  /// The type of network configuration on the instance.
  final pulumi.Input<InstanceConfigNetworkConfig?>? networkConfig,

  /// Server network template name. Filled if InstanceConfig.multivlan_config is true.
  final pulumi.Input<String?>? networkTemplate,

  /// OS image to initialize the instance. [Available images](https://cloud.google.com/bare-metal/docs/bms-planning#server_configurations)
  final pulumi.Input<String?>? osImage,

  /// Private network address, if any. Filled if InstanceConfig.multivlan_config is false.
  final pulumi.Input<NetworkAddress?>? privateNetwork,

  /// Optional. List of names of ssh keys used to provision the instance.
  final pulumi.Input<List<String>?>? sshKeyNames,

  /// User note field, it can be used by customers to add additional information for the BMS Ops team .
  final pulumi.Input<String?>? userNote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountNetworksEnabled': ?accountNetworksEnabled,
      'clientNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkAddress,
            Map<String, dynamic>
          >(clientNetwork, (value) => value.toMap()),
      'hyperthreading': ?hyperthreading,
      'id': ?id,
      'instanceType': ?instanceType,
      'logicalInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudBaremetalsolutionV2LogicalInterface>,
            List<Map<String, dynamic>>
          >(
            logicalInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudBaremetalsolutionV2LogicalInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceConfigNetworkConfig,
            String
          >(networkConfig, (value) => value.wireValue),
      'networkTemplate': ?networkTemplate,
      'osImage': ?osImage,
      'privateNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkAddress,
            Map<String, dynamic>
          >(privateNetwork, (value) => value.toMap()),
      'sshKeyNames': ?sshKeyNames,
      'userNote': ?userNote,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountNetworksEnabled: pulumi.decodeOptionalInput(
        map['accountNetworksEnabled'],
        pulumi.decodeBool,
      ),
      clientNetwork: pulumi.decodeOptionalObjectInput(
        map['clientNetwork'],
        NetworkAddress.fromMap,
      ),
      hyperthreading: pulumi.decodeOptionalInput(
        map['hyperthreading'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      logicalInterfaces: pulumi.decodeOptionalInput(
        map['logicalInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBaremetalsolutionV2LogicalInterface.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeEnumOptionalInput(
        map['networkConfig'],
        InstanceConfigNetworkConfig.fromValue,
      ),
      networkTemplate: pulumi.decodeOptionalInput(
        map['networkTemplate'],
        pulumi.decodeString,
      ),
      osImage: pulumi.decodeOptionalInput(map['osImage'], pulumi.decodeString),
      privateNetwork: pulumi.decodeOptionalObjectInput(
        map['privateNetwork'],
        NetworkAddress.fromMap,
      ),
      sshKeyNames: pulumi.decodeOptionalInput(
        map['sshKeyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userNote: pulumi.decodeOptionalInput(
        map['userNote'],
        pulumi.decodeString,
      ),
    );
  }
}
