// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details Related To Provision Resource.
class ProvisioningDetails {
  /// Auto Provisioning Details.
  final pulumi.Input<dynamic>? autoProvisioningStatus;

  /// Management Resource ArmId.
  final pulumi.Input<String?>? managementResourceArmId;

  /// Provisioning Resource Arm ID.
  final pulumi.Input<String?>? provisioningArmId;

  /// Provisioning End Point.
  final pulumi.Input<String?>? provisioningEndPoint;

  /// Quantity of the devices.
  final pulumi.Input<int?>? quantity;

  /// Arc Enabled Resource Arm id.
  final pulumi.Input<String?>? readyToConnectArmId;

  /// Serial Number for the Device.
  final pulumi.Input<String?>? serialNumber;

  /// Vendor Name for the Device , (for 1P devices - Microsoft).
  final pulumi.Input<String?>? vendorName;

  /// Creates a new [ProvisioningDetails].
  /// [autoProvisioningStatus] Auto Provisioning Details.
  /// [managementResourceArmId] Management Resource ArmId.
  /// [provisioningArmId] Provisioning Resource Arm ID.
  /// [provisioningEndPoint] Provisioning End Point.
  /// [quantity] Quantity of the devices.
  /// [readyToConnectArmId] Arc Enabled Resource Arm id.
  /// [serialNumber] Serial Number for the Device.
  /// [vendorName] Vendor Name for the Device , (for 1P devices - Microsoft).
  new({
    this.autoProvisioningStatus,
    this.managementResourceArmId,
    this.provisioningArmId,
    this.provisioningEndPoint,
    pulumi.Input<int?>? quantity,
    this.readyToConnectArmId,
    this.serialNumber,
    this.vendorName,
  }) : quantity = quantity ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoProvisioningStatus': ?autoProvisioningStatus,
      'managementResourceArmId': ?managementResourceArmId,
      'provisioningArmId': ?provisioningArmId,
      'provisioningEndPoint': ?provisioningEndPoint,
      'quantity': ?quantity,
      'readyToConnectArmId': ?readyToConnectArmId,
      'serialNumber': ?serialNumber,
      'vendorName': ?vendorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoProvisioningStatus: pulumi.decodeOptionalInput(
        map['autoProvisioningStatus'],
        (value) => value,
      ),
      managementResourceArmId: pulumi.decodeOptionalInput(
        map['managementResourceArmId'],
        pulumi.decodeString,
      ),
      provisioningArmId: pulumi.decodeOptionalInput(
        map['provisioningArmId'],
        pulumi.decodeString,
      ),
      provisioningEndPoint: pulumi.decodeOptionalInput(
        map['provisioningEndPoint'],
        pulumi.decodeString,
      ),
      quantity: pulumi.decodeOptionalInput(map['quantity'], pulumi.decodeInt),
      readyToConnectArmId: pulumi.decodeOptionalInput(
        map['readyToConnectArmId'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeOptionalInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      vendorName: pulumi.decodeOptionalInput(
        map['vendorName'],
        pulumi.decodeString,
      ),
    );
  }
}
