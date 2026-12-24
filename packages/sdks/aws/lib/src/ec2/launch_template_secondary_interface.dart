// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplateSecondaryInterface({
  /// Whether the secondary interface is deleted when the instance is terminated. The only supported value is `true`.
  final pulumi.Input<bool?>? deleteOnTermination,

  /// Device index for the secondary interface attachment.
  final pulumi.Input<int?>? deviceIndex,

  /// Type of secondary interface. The only supported value is: `secondary`.
  final pulumi.Input<String?>? interfaceType,

  /// Index of the network card.
  final pulumi.Input<int?>? networkCardIndex,

  /// Number of private IPv4 addresses to assign to the secondary interface.
  final pulumi.Input<int?>? privateIpAddressCount,

  /// Private IPv4 addresses to assign to the secondary interface.
  final pulumi.Input<List<String>?>? privateIpAddresses,

  /// ID of the secondary subnet.
  final pulumi.Input<String?>? secondarySubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': ?deleteOnTermination,
      'deviceIndex': ?deviceIndex,
      'interfaceType': ?interfaceType,
      'networkCardIndex': ?networkCardIndex,
      'privateIpAddressCount': ?privateIpAddressCount,
      'privateIpAddresses': ?privateIpAddresses,
      'secondarySubnetId': ?secondarySubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeOptionalInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceIndex: pulumi.decodeOptionalInput(
        map['deviceIndex'],
        pulumi.decodeInt,
      ),
      interfaceType: pulumi.decodeOptionalInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      networkCardIndex: pulumi.decodeOptionalInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      privateIpAddressCount: pulumi.decodeOptionalInput(
        map['privateIpAddressCount'],
        pulumi.decodeInt,
      ),
      privateIpAddresses: pulumi.decodeOptionalInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondarySubnetId: pulumi.decodeOptionalInput(
        map['secondarySubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
