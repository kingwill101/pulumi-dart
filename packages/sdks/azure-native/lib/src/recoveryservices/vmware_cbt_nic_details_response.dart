// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMwareCbt NIC details.
class const VMwareCbtNicDetailsResponse({
  /// A value indicating whether this is the primary NIC.
  final pulumi.Input<String?>? isPrimaryNic,

  /// A value indicating whether this NIC is selected for migration.
  final pulumi.Input<String?>? isSelectedForMigration,

  /// The NIC Id.
  required final pulumi.Input<String> nicId,

  /// The source IP address.
  required final pulumi.Input<String> sourceIPAddress,

  /// The source IP address type.
  required final pulumi.Input<String> sourceIPAddressType,

  /// Source network Id.
  required final pulumi.Input<String> sourceNetworkId,

  /// The target IP address.
  final pulumi.Input<String?>? targetIPAddress,

  /// The target IP address type.
  final pulumi.Input<String?>? targetIPAddressType,

  /// Target NIC name.
  final pulumi.Input<String?>? targetNicName,

  /// Target subnet name.
  final pulumi.Input<String?>? targetSubnetName,

  /// The test IP address.
  final pulumi.Input<String?>? testIPAddress,

  /// The test IP address type.
  final pulumi.Input<String?>? testIPAddressType,

  /// Source network Id.
  final pulumi.Input<String?>? testNetworkId,

  /// Test subnet name.
  final pulumi.Input<String?>? testSubnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isPrimaryNic': ?isPrimaryNic,
      'isSelectedForMigration': ?isSelectedForMigration,
      'nicId': nicId,
      'sourceIPAddress': sourceIPAddress,
      'sourceIPAddressType': sourceIPAddressType,
      'sourceNetworkId': sourceNetworkId,
      'targetIPAddress': ?targetIPAddress,
      'targetIPAddressType': ?targetIPAddressType,
      'targetNicName': ?targetNicName,
      'targetSubnetName': ?targetSubnetName,
      'testIPAddress': ?testIPAddress,
      'testIPAddressType': ?testIPAddressType,
      'testNetworkId': ?testNetworkId,
      'testSubnetName': ?testSubnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPrimaryNic: pulumi.decodeOptionalInput(
        map['isPrimaryNic'],
        pulumi.decodeString,
      ),
      isSelectedForMigration: pulumi.decodeOptionalInput(
        map['isSelectedForMigration'],
        pulumi.decodeString,
      ),
      nicId: pulumi.decodeInput(map['nicId'], pulumi.decodeString),
      sourceIPAddress: pulumi.decodeInput(
        map['sourceIPAddress'],
        pulumi.decodeString,
      ),
      sourceIPAddressType: pulumi.decodeInput(
        map['sourceIPAddressType'],
        pulumi.decodeString,
      ),
      sourceNetworkId: pulumi.decodeInput(
        map['sourceNetworkId'],
        pulumi.decodeString,
      ),
      targetIPAddress: pulumi.decodeOptionalInput(
        map['targetIPAddress'],
        pulumi.decodeString,
      ),
      targetIPAddressType: pulumi.decodeOptionalInput(
        map['targetIPAddressType'],
        pulumi.decodeString,
      ),
      targetNicName: pulumi.decodeOptionalInput(
        map['targetNicName'],
        pulumi.decodeString,
      ),
      targetSubnetName: pulumi.decodeOptionalInput(
        map['targetSubnetName'],
        pulumi.decodeString,
      ),
      testIPAddress: pulumi.decodeOptionalInput(
        map['testIPAddress'],
        pulumi.decodeString,
      ),
      testIPAddressType: pulumi.decodeOptionalInput(
        map['testIPAddressType'],
        pulumi.decodeString,
      ),
      testNetworkId: pulumi.decodeOptionalInput(
        map['testNetworkId'],
        pulumi.decodeString,
      ),
      testSubnetName: pulumi.decodeOptionalInput(
        map['testSubnetName'],
        pulumi.decodeString,
      ),
    );
  }
}
