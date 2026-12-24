// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hardware profile for the machine
class const HardwareProfileResponse({
  /// Number of cpu cores in the machine
  required final pulumi.Input<double> cpuCores,

  /// Number of cpu sockets in the machine
  required final pulumi.Input<double> cpuSockets,

  /// manufacturer info of the machine
  required final pulumi.Input<String> manufacturer,

  /// Memory capacity of the machine
  required final pulumi.Input<double> memoryCapacityInGb,

  /// Model info of the machine
  required final pulumi.Input<String> model,

  /// Process type of the machine
  required final pulumi.Input<String> processorType,

  /// Serial number of the machine
  required final pulumi.Input<String> serialNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuCores': cpuCores,
      'cpuSockets': cpuSockets,
      'manufacturer': manufacturer,
      'memoryCapacityInGb': memoryCapacityInGb,
      'model': model,
      'processorType': processorType,
      'serialNumber': serialNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuCores: pulumi.decodeInput(map['cpuCores'], pulumi.decodeNumber),
      cpuSockets: pulumi.decodeInput(map['cpuSockets'], pulumi.decodeNumber),
      manufacturer: pulumi.decodeInput(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      memoryCapacityInGb: pulumi.decodeInput(
        map['memoryCapacityInGb'],
        pulumi.decodeNumber,
      ),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      processorType: pulumi.decodeInput(
        map['processorType'],
        pulumi.decodeString,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
    );
  }
}
