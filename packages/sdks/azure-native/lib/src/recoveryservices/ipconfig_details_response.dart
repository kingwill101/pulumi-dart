// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IPConfigDetailsResponse({
  final pulumi.Input<String?>? ipAddressType,
  final pulumi.Input<bool?>? isPrimary,
  final pulumi.Input<bool?>? isSeletedForFailover,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? recoveryIPAddressType,
  final pulumi.Input<List<String>?>? recoveryLBBackendAddressPoolIds,
  final pulumi.Input<String?>? recoveryPublicIPAddressId,
  final pulumi.Input<String?>? recoveryStaticIPAddress,
  final pulumi.Input<String?>? recoverySubnetName,
  final pulumi.Input<String?>? staticIPAddress,
  final pulumi.Input<String?>? subnetName,
  final pulumi.Input<List<String>?>? tfoLBBackendAddressPoolIds,
  final pulumi.Input<String?>? tfoPublicIPAddressId,
  final pulumi.Input<String?>? tfoStaticIPAddress,
  final pulumi.Input<String?>? tfoSubnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddressType': ?ipAddressType,
      'isPrimary': ?isPrimary,
      'isSeletedForFailover': ?isSeletedForFailover,
      'name': ?name,
      'recoveryIPAddressType': ?recoveryIPAddressType,
      'recoveryLBBackendAddressPoolIds': ?recoveryLBBackendAddressPoolIds,
      'recoveryPublicIPAddressId': ?recoveryPublicIPAddressId,
      'recoveryStaticIPAddress': ?recoveryStaticIPAddress,
      'recoverySubnetName': ?recoverySubnetName,
      'staticIPAddress': ?staticIPAddress,
      'subnetName': ?subnetName,
      'tfoLBBackendAddressPoolIds': ?tfoLBBackendAddressPoolIds,
      'tfoPublicIPAddressId': ?tfoPublicIPAddressId,
      'tfoStaticIPAddress': ?tfoStaticIPAddress,
      'tfoSubnetName': ?tfoSubnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      isPrimary: pulumi.decodeOptionalInput(
        map['isPrimary'],
        pulumi.decodeBool,
      ),
      isSeletedForFailover: pulumi.decodeOptionalInput(
        map['isSeletedForFailover'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recoveryIPAddressType: pulumi.decodeOptionalInput(
        map['recoveryIPAddressType'],
        pulumi.decodeString,
      ),
      recoveryLBBackendAddressPoolIds: pulumi.decodeOptionalInput(
        map['recoveryLBBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      recoveryPublicIPAddressId: pulumi.decodeOptionalInput(
        map['recoveryPublicIPAddressId'],
        pulumi.decodeString,
      ),
      recoveryStaticIPAddress: pulumi.decodeOptionalInput(
        map['recoveryStaticIPAddress'],
        pulumi.decodeString,
      ),
      recoverySubnetName: pulumi.decodeOptionalInput(
        map['recoverySubnetName'],
        pulumi.decodeString,
      ),
      staticIPAddress: pulumi.decodeOptionalInput(
        map['staticIPAddress'],
        pulumi.decodeString,
      ),
      subnetName: pulumi.decodeOptionalInput(
        map['subnetName'],
        pulumi.decodeString,
      ),
      tfoLBBackendAddressPoolIds: pulumi.decodeOptionalInput(
        map['tfoLBBackendAddressPoolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tfoPublicIPAddressId: pulumi.decodeOptionalInput(
        map['tfoPublicIPAddressId'],
        pulumi.decodeString,
      ),
      tfoStaticIPAddress: pulumi.decodeOptionalInput(
        map['tfoStaticIPAddress'],
        pulumi.decodeString,
      ),
      tfoSubnetName: pulumi.decodeOptionalInput(
        map['tfoSubnetName'],
        pulumi.decodeString,
      ),
    );
  }
}
