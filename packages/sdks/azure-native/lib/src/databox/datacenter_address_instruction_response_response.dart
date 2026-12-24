// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Datacenter instruction for given storage location.
class const DatacenterAddressInstructionResponseResponse({
  /// Data center communication instruction
  required final pulumi.Input<String> communicationInstruction,

  /// Azure Location where the Data Center serves primarily.
  required final pulumi.Input<String> dataCenterAzureLocation,

  /// Data center address type
  /// Expected value is 'DatacenterAddressInstruction'.
  required final pulumi.Input<String> datacenterAddressType,

  /// List of supported carriers for return shipment.
  required final pulumi.Input<List<String>> supportedCarriersForReturnShipment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communicationInstruction': communicationInstruction,
      'dataCenterAzureLocation': dataCenterAzureLocation,
      'datacenterAddressType': datacenterAddressType,
      'supportedCarriersForReturnShipment': supportedCarriersForReturnShipment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communicationInstruction: pulumi.decodeInput(
        map['communicationInstruction'],
        pulumi.decodeString,
      ),
      dataCenterAzureLocation: pulumi.decodeInput(
        map['dataCenterAzureLocation'],
        pulumi.decodeString,
      ),
      datacenterAddressType: pulumi.decodeInput(
        map['datacenterAddressType'],
        pulumi.decodeString,
      ),
      supportedCarriersForReturnShipment: pulumi.decodeInput(
        map['supportedCarriersForReturnShipment'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
