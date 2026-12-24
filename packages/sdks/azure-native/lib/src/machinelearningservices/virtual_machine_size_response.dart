// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'estimated_vmprices_response.dart';

/// Describes the properties of a VM size.
class const VirtualMachineSizeResponse({
  /// The estimated price information for using a VM.
  final pulumi.Input<EstimatedVMPricesResponse?>? estimatedVMPrices,

  /// The family name of the virtual machine size.
  required final pulumi.Input<String> family,

  /// The number of gPUs supported by the virtual machine size.
  required final pulumi.Input<int> gpus,

  /// Specifies if the virtual machine size supports low priority VMs.
  required final pulumi.Input<bool> lowPriorityCapable,

  /// The resource volume size, in MB, allowed by the virtual machine size.
  required final pulumi.Input<int> maxResourceVolumeMB,

  /// The amount of memory, in GB, supported by the virtual machine size.
  required final pulumi.Input<double> memoryGB,

  /// The name of the virtual machine size.
  required final pulumi.Input<String> name,

  /// The OS VHD disk size, in MB, allowed by the virtual machine size.
  required final pulumi.Input<int> osVhdSizeMB,

  /// Specifies if the virtual machine size supports premium IO.
  required final pulumi.Input<bool> premiumIO,

  /// Specifies the compute types supported by the virtual machine size.
  final pulumi.Input<List<String>?>? supportedComputeTypes,

  /// The number of vCPUs supported by the virtual machine size.
  required final pulumi.Input<int> vCPUs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedVMPrices':
          ?pulumi.Input.mapOptionalInputValue<
            EstimatedVMPricesResponse,
            Map<String, dynamic>
          >(estimatedVMPrices, (value) => value.toMap()),
      'family': family,
      'gpus': gpus,
      'lowPriorityCapable': lowPriorityCapable,
      'maxResourceVolumeMB': maxResourceVolumeMB,
      'memoryGB': memoryGB,
      'name': name,
      'osVhdSizeMB': osVhdSizeMB,
      'premiumIO': premiumIO,
      'supportedComputeTypes': ?supportedComputeTypes,
      'vCPUs': vCPUs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedVMPrices: pulumi.decodeOptionalObjectInput(
        map['estimatedVMPrices'],
        EstimatedVMPricesResponse.fromMap,
      ),
      family: pulumi.decodeInput(map['family'], pulumi.decodeString),
      gpus: pulumi.decodeInput(map['gpus'], pulumi.decodeInt),
      lowPriorityCapable: pulumi.decodeInput(
        map['lowPriorityCapable'],
        pulumi.decodeBool,
      ),
      maxResourceVolumeMB: pulumi.decodeInput(
        map['maxResourceVolumeMB'],
        pulumi.decodeInt,
      ),
      memoryGB: pulumi.decodeInput(map['memoryGB'], pulumi.decodeNumber),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      osVhdSizeMB: pulumi.decodeInput(map['osVhdSizeMB'], pulumi.decodeInt),
      premiumIO: pulumi.decodeInput(map['premiumIO'], pulumi.decodeBool),
      supportedComputeTypes: pulumi.decodeOptionalInput(
        map['supportedComputeTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vCPUs: pulumi.decodeInput(map['vCPUs'], pulumi.decodeInt),
    );
  }
}
