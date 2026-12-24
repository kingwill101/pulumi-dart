// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InMageRcm NIC details.
class const InMageRcmNicDetailsResponse({
  /// A value indicating whether this is the primary NIC.
  final pulumi.Input<String?>? isPrimaryNic,

  /// A value indicating whether this NIC is selected for failover.
  final pulumi.Input<String?>? isSelectedForFailover,

  /// The NIC Id.
  required final pulumi.Input<String> nicId,

  /// The source IP address.
  required final pulumi.Input<String> sourceIPAddress,

  /// The source IP address type.
  required final pulumi.Input<String> sourceIPAddressType,

  /// Source network Id.
  required final pulumi.Input<String> sourceNetworkId,

  /// Source subnet name.
  required final pulumi.Input<String> sourceSubnetName,

  /// The target IP address.
  final pulumi.Input<String?>? targetIPAddress,

  /// The target IP address type.
  final pulumi.Input<String?>? targetIPAddressType,

  /// The target NIC name.
  final pulumi.Input<String?>? targetNicName,

  /// Target subnet name.
  final pulumi.Input<String?>? targetSubnetName,

  /// The test IP address.
  final pulumi.Input<String?>? testIPAddress,

  /// The test IP address type.
  final pulumi.Input<String?>? testIPAddressType,

  /// Test subnet name.
  final pulumi.Input<String?>? testSubnetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isPrimaryNic': ?isPrimaryNic,
      'isSelectedForFailover': ?isSelectedForFailover,
      'nicId': nicId,
      'sourceIPAddress': sourceIPAddress,
      'sourceIPAddressType': sourceIPAddressType,
      'sourceNetworkId': sourceNetworkId,
      'sourceSubnetName': sourceSubnetName,
      'targetIPAddress': ?targetIPAddress,
      'targetIPAddressType': ?targetIPAddressType,
      'targetNicName': ?targetNicName,
      'targetSubnetName': ?targetSubnetName,
      'testIPAddress': ?testIPAddress,
      'testIPAddressType': ?testIPAddressType,
      'testSubnetName': ?testSubnetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isPrimaryNic: pulumi.decodeOptionalInput(
        map['isPrimaryNic'],
        pulumi.decodeString,
      ),
      isSelectedForFailover: pulumi.decodeOptionalInput(
        map['isSelectedForFailover'],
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
      sourceSubnetName: pulumi.decodeInput(
        map['sourceSubnetName'],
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
      testSubnetName: pulumi.decodeOptionalInput(
        map['testSubnetName'],
        pulumi.decodeString,
      ),
    );
  }
}
