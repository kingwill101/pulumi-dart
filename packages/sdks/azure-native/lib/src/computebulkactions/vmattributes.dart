// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmattribute_min_max_double.dart';
import 'vmattribute_min_max_integer.dart';

/// VMAttributes that will be used to filter VMSizes which will be used to launch instances.
class const VMAttributes({
  /// The range of accelerator count specified from min to max. Optional parameter. Either Min or Max is required if specified.
  /// acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<VMAttributeMinMaxInteger?>? acceleratorCount,

  /// The accelerator manufacturers specified as a list.
  /// acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<List<dynamic>?>? acceleratorManufacturers,

  /// Specifies whether the VMSize supporting accelerator should be used to launch instances or not.
  /// acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<dynamic>? acceleratorSupport,

  /// The accelerator types specified as a list. acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<List<dynamic>?>? acceleratorTypes,

  /// Specifies which VMSizes should be allowed while filtering on VMAttributes. Cannot be specified together with excludedVMSizes. Maximum of 10 VM sizes allowed. Optional parameter.
  final pulumi.Input<List<String>?>? allowedVMSizes,

  /// The VM architecture types specified as a list. Must be specified if VMAttributes are specified. Must be compatible with image used.
  required final pulumi.Input<List<dynamic>> architectureTypes,

  /// Specifies whether the VMSize supporting burstable capability should be used to launch instances or not.
  final pulumi.Input<dynamic>? burstableSupport,

  /// The VM CPU manufacturers specified as a list. Optional parameter.
  final pulumi.Input<List<dynamic>?>? cpuManufacturers,

  /// The range of data disk count specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxInteger?>? dataDiskCount,

  /// Specifies which VMSizes should be excluded while filtering on VMAttributes. Cannot be specified together with allowedVMSizes. Maximum of 10 VM sizes allowed. Optional parameter.
  final pulumi.Input<List<String>?>? excludedVMSizes,

  /// The hyperV generations specified as a list. Optional parameter.
  final pulumi.Input<List<dynamic>?>? hyperVGenerations,

  /// The local storage disk types specified as a list. LocalStorageSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If localStorageSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<List<dynamic>?>? localStorageDiskTypes,

  /// LocalStorageSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If localStorageSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<VMAttributeMinMaxDouble?>? localStorageInGiB,

  /// Specifies whether the VMSize supporting local storage should be used to launch instances or not.
  /// Included - Default if not specified as most Azure VMs support local storage.
  final pulumi.Input<dynamic>? localStorageSupport,

  /// The range of memory specified from Min to Max. Must be specified if VMAttributes are specified, either Min or Max is required if specified.
  required final pulumi.Input<VMAttributeMinMaxDouble> memoryInGiB,

  /// The range of memory in GiB per vCPU specified from min to max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxDouble?>? memoryInGiBPerVCpu,

  /// The range of network bandwidth in Mbps specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxDouble?>? networkBandwidthInMbps,

  /// The range of network interface count specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxInteger?>? networkInterfaceCount,

  /// The range of RDMA (Remote Direct Memory Access) network interface count specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  /// rdmaSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If rdmaSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<VMAttributeMinMaxInteger?>? rdmaNetworkInterfaceCount,

  /// Specifies whether the VMSize supporting RDMA (Remote Direct Memory Access) should be used to build launch instances or not.
  final pulumi.Input<dynamic>? rdmaSupport,

  /// The range of vCpuCount specified from Min to Max. Must be specified if VMAttributes are specified, either Min or Max is required if specified.
  required final pulumi.Input<VMAttributeMinMaxInteger> vCpuCount,

  /// The VM category specified as a list. Optional parameter.
  final pulumi.Input<List<dynamic>?>? vmCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxInteger,
            Map<String, dynamic>
          >(acceleratorCount, (value) => value.toMap()),
      'acceleratorManufacturers': ?acceleratorManufacturers,
      'acceleratorSupport': ?acceleratorSupport,
      'acceleratorTypes': ?acceleratorTypes,
      'allowedVMSizes': ?allowedVMSizes,
      'architectureTypes': architectureTypes,
      'burstableSupport': ?burstableSupport,
      'cpuManufacturers': ?cpuManufacturers,
      'dataDiskCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxInteger,
            Map<String, dynamic>
          >(dataDiskCount, (value) => value.toMap()),
      'excludedVMSizes': ?excludedVMSizes,
      'hyperVGenerations': ?hyperVGenerations,
      'localStorageDiskTypes': ?localStorageDiskTypes,
      'localStorageInGiB':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxDouble,
            Map<String, dynamic>
          >(localStorageInGiB, (value) => value.toMap()),
      'localStorageSupport': ?localStorageSupport,
      'memoryInGiB':
          pulumi.Input.mapInputValue<
            VMAttributeMinMaxDouble,
            Map<String, dynamic>
          >(memoryInGiB, (value) => value.toMap()),
      'memoryInGiBPerVCpu':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxDouble,
            Map<String, dynamic>
          >(memoryInGiBPerVCpu, (value) => value.toMap()),
      'networkBandwidthInMbps':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxDouble,
            Map<String, dynamic>
          >(networkBandwidthInMbps, (value) => value.toMap()),
      'networkInterfaceCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxInteger,
            Map<String, dynamic>
          >(networkInterfaceCount, (value) => value.toMap()),
      'rdmaNetworkInterfaceCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxInteger,
            Map<String, dynamic>
          >(rdmaNetworkInterfaceCount, (value) => value.toMap()),
      'rdmaSupport': ?rdmaSupport,
      'vCpuCount':
          pulumi.Input.mapInputValue<
            VMAttributeMinMaxInteger,
            Map<String, dynamic>
          >(vCpuCount, (value) => value.toMap()),
      'vmCategories': ?vmCategories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalObjectInput(
        map['acceleratorCount'],
        VMAttributeMinMaxInteger.fromMap,
      ),
      acceleratorManufacturers: pulumi.decodeOptionalInput(
        map['acceleratorManufacturers'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      acceleratorSupport: pulumi.decodeOptionalInput(
        map['acceleratorSupport'],
        (value) => value,
      ),
      acceleratorTypes: pulumi.decodeOptionalInput(
        map['acceleratorTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      allowedVMSizes: pulumi.decodeOptionalInput(
        map['allowedVMSizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      architectureTypes: pulumi.decodeInput(
        map['architectureTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      burstableSupport: pulumi.decodeOptionalInput(
        map['burstableSupport'],
        (value) => value,
      ),
      cpuManufacturers: pulumi.decodeOptionalInput(
        map['cpuManufacturers'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      dataDiskCount: pulumi.decodeOptionalObjectInput(
        map['dataDiskCount'],
        VMAttributeMinMaxInteger.fromMap,
      ),
      excludedVMSizes: pulumi.decodeOptionalInput(
        map['excludedVMSizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hyperVGenerations: pulumi.decodeOptionalInput(
        map['hyperVGenerations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      localStorageDiskTypes: pulumi.decodeOptionalInput(
        map['localStorageDiskTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      localStorageInGiB: pulumi.decodeOptionalObjectInput(
        map['localStorageInGiB'],
        VMAttributeMinMaxDouble.fromMap,
      ),
      localStorageSupport: pulumi.decodeOptionalInput(
        map['localStorageSupport'],
        (value) => value,
      ),
      memoryInGiB: pulumi.decodeObjectInput(
        map['memoryInGiB'],
        VMAttributeMinMaxDouble.fromMap,
      ),
      memoryInGiBPerVCpu: pulumi.decodeOptionalObjectInput(
        map['memoryInGiBPerVCpu'],
        VMAttributeMinMaxDouble.fromMap,
      ),
      networkBandwidthInMbps: pulumi.decodeOptionalObjectInput(
        map['networkBandwidthInMbps'],
        VMAttributeMinMaxDouble.fromMap,
      ),
      networkInterfaceCount: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceCount'],
        VMAttributeMinMaxInteger.fromMap,
      ),
      rdmaNetworkInterfaceCount: pulumi.decodeOptionalObjectInput(
        map['rdmaNetworkInterfaceCount'],
        VMAttributeMinMaxInteger.fromMap,
      ),
      rdmaSupport: pulumi.decodeOptionalInput(
        map['rdmaSupport'],
        (value) => value,
      ),
      vCpuCount: pulumi.decodeObjectInput(
        map['vCpuCount'],
        VMAttributeMinMaxInteger.fromMap,
      ),
      vmCategories: pulumi.decodeOptionalInput(
        map['vmCategories'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
