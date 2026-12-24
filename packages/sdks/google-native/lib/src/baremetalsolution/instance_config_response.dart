// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_baremetalsolution_v2_logical_interface_response.dart';
import 'network_address_response.dart';

/// Configuration parameters for a new instance.
class const InstanceConfigResponse({
  /// If true networks can be from different projects of the same vendor account.
  required final pulumi.Input<bool> accountNetworksEnabled,

  /// Client network address. Filled if InstanceConfig.multivlan_config is false.
  required final pulumi.Input<NetworkAddressResponse> clientNetwork,

  /// Whether the instance should be provisioned with Hyperthreading enabled.
  required final pulumi.Input<bool> hyperthreading,

  /// Instance type. [Available types](https://cloud.google.com/bare-metal/docs/bms-planning#server_configurations)
  required final pulumi.Input<String> instanceType,

  /// List of logical interfaces for the instance. The number of logical interfaces will be the same as number of hardware bond/nic on the chosen network template. Filled if InstanceConfig.multivlan_config is true.
  required final pulumi.Input<
    List<GoogleCloudBaremetalsolutionV2LogicalInterfaceResponse>
  >
  logicalInterfaces,

  /// The name of the instance config.
  required final pulumi.Input<String> name,

  /// The type of network configuration on the instance.
  required final pulumi.Input<String> networkConfig,

  /// Server network template name. Filled if InstanceConfig.multivlan_config is true.
  required final pulumi.Input<String> networkTemplate,

  /// OS image to initialize the instance. [Available images](https://cloud.google.com/bare-metal/docs/bms-planning#server_configurations)
  required final pulumi.Input<String> osImage,

  /// Private network address, if any. Filled if InstanceConfig.multivlan_config is false.
  required final pulumi.Input<NetworkAddressResponse> privateNetwork,

  /// Optional. List of names of ssh keys used to provision the instance.
  required final pulumi.Input<List<String>> sshKeyNames,

  /// User note field, it can be used by customers to add additional information for the BMS Ops team .
  required final pulumi.Input<String> userNote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountNetworksEnabled': accountNetworksEnabled,
      'clientNetwork':
          pulumi.Input.mapInputValue<
            NetworkAddressResponse,
            Map<String, dynamic>
          >(clientNetwork, (value) => value.toMap()),
      'hyperthreading': hyperthreading,
      'instanceType': instanceType,
      'logicalInterfaces':
          pulumi.Input.mapInputValue<
            List<GoogleCloudBaremetalsolutionV2LogicalInterfaceResponse>,
            List<Map<String, dynamic>>
          >(
            logicalInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudBaremetalsolutionV2LogicalInterfaceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'networkConfig': networkConfig,
      'networkTemplate': networkTemplate,
      'osImage': osImage,
      'privateNetwork':
          pulumi.Input.mapInputValue<
            NetworkAddressResponse,
            Map<String, dynamic>
          >(privateNetwork, (value) => value.toMap()),
      'sshKeyNames': sshKeyNames,
      'userNote': userNote,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountNetworksEnabled: pulumi.decodeInput(
        map['accountNetworksEnabled'],
        pulumi.decodeBool,
      ),
      clientNetwork: pulumi.decodeObjectInput(
        map['clientNetwork'],
        NetworkAddressResponse.fromMap,
      ),
      hyperthreading: pulumi.decodeInput(
        map['hyperthreading'],
        pulumi.decodeBool,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      logicalInterfaces: pulumi.decodeInput(
        map['logicalInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBaremetalsolutionV2LogicalInterfaceResponse.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkConfig: pulumi.decodeInput(
        map['networkConfig'],
        pulumi.decodeString,
      ),
      networkTemplate: pulumi.decodeInput(
        map['networkTemplate'],
        pulumi.decodeString,
      ),
      osImage: pulumi.decodeInput(map['osImage'], pulumi.decodeString),
      privateNetwork: pulumi.decodeObjectInput(
        map['privateNetwork'],
        NetworkAddressResponse.fromMap,
      ),
      sshKeyNames: pulumi.decodeInput(
        map['sshKeyNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userNote: pulumi.decodeInput(map['userNote'], pulumi.decodeString),
    );
  }
}
