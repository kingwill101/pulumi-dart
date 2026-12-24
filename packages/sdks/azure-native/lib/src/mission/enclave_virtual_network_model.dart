// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_configuration.dart';

/// Enclave Virtual Network Properties
class EnclaveVirtualNetworkModel {
  /// Allow Subnet Communication.
  final pulumi.Input<bool?>? allowSubnetCommunication;

  /// Custom CIDR Range.
  final pulumi.Input<String?>? customCidrRange;

  /// Network Name.
  final pulumi.Input<String?>? networkName;

  /// Network Size.
  final pulumi.Input<String?>? networkSize;

  /// Subnet Configurations.
  final pulumi.Input<List<SubnetConfiguration>?>? subnetConfigurations;

  /// Creates a new [EnclaveVirtualNetworkModel].
  /// [allowSubnetCommunication] Allow Subnet Communication.
  /// [customCidrRange] Custom CIDR Range.
  /// [networkName] Network Name.
  /// [networkSize] Network Size.
  /// [subnetConfigurations] Subnet Configurations.
  new({
    pulumi.Input<bool?>? allowSubnetCommunication,
    this.customCidrRange,
    this.networkName,
    this.networkSize,
    this.subnetConfigurations,
  }) : allowSubnetCommunication =
           allowSubnetCommunication ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSubnetCommunication': ?allowSubnetCommunication,
      'customCidrRange': ?customCidrRange,
      'networkName': ?networkName,
      'networkSize': ?networkSize,
      'subnetConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetConfiguration>,
            List<Map<String, dynamic>>
          >(
            subnetConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SubnetConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSubnetCommunication: pulumi.decodeOptionalInput(
        map['allowSubnetCommunication'],
        pulumi.decodeBool,
      ),
      customCidrRange: pulumi.decodeOptionalInput(
        map['customCidrRange'],
        pulumi.decodeString,
      ),
      networkName: pulumi.decodeOptionalInput(
        map['networkName'],
        pulumi.decodeString,
      ),
      networkSize: pulumi.decodeOptionalInput(
        map['networkSize'],
        pulumi.decodeString,
      ),
      subnetConfigurations: pulumi.decodeOptionalInput(
        map['subnetConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubnetConfiguration.fromMap),
      ),
    );
  }
}
