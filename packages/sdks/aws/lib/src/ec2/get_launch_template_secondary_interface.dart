// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLaunchTemplateSecondaryInterface({
  required final pulumi.Input<bool> deleteOnTermination,
  required final pulumi.Input<int> deviceIndex,
  required final pulumi.Input<String> interfaceType,
  required final pulumi.Input<int> networkCardIndex,
  required final pulumi.Input<int> privateIpAddressCount,
  required final pulumi.Input<List<String>> privateIpAddresses,
  required final pulumi.Input<String> secondarySubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteOnTermination': deleteOnTermination,
      'deviceIndex': deviceIndex,
      'interfaceType': interfaceType,
      'networkCardIndex': networkCardIndex,
      'privateIpAddressCount': privateIpAddressCount,
      'privateIpAddresses': privateIpAddresses,
      'secondarySubnetId': secondarySubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteOnTermination: pulumi.decodeInput(
        map['deleteOnTermination'],
        pulumi.decodeBool,
      ),
      deviceIndex: pulumi.decodeInput(map['deviceIndex'], pulumi.decodeInt),
      interfaceType: pulumi.decodeInput(
        map['interfaceType'],
        pulumi.decodeString,
      ),
      networkCardIndex: pulumi.decodeInput(
        map['networkCardIndex'],
        pulumi.decodeInt,
      ),
      privateIpAddressCount: pulumi.decodeInput(
        map['privateIpAddressCount'],
        pulumi.decodeInt,
      ),
      privateIpAddresses: pulumi.decodeInput(
        map['privateIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secondarySubnetId: pulumi.decodeInput(
        map['secondarySubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
