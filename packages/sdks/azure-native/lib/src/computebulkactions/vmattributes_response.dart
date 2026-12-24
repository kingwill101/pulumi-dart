// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmattribute_min_max_double_response.dart';
import 'vmattribute_min_max_integer_response.dart';

/// VMAttributes that will be used to filter VMSizes which will be used to launch instances.
class const VMAttributesResponse({
  /// The range of accelerator count specified from min to max. Optional parameter. Either Min or Max is required if specified.
  /// acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<VMAttributeMinMaxIntegerResponse?>? acceleratorCount,

  /// The accelerator manufacturers specified as a list.
  /// acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<List<String>?>? acceleratorManufacturers,

  /// Specifies whether the VMSize supporting accelerator should be used to launch instances or not.
  /// acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<String?>? acceleratorSupport,

  /// The accelerator types specified as a list. acceleratorSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If acceleratorSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<List<String>?>? acceleratorTypes,

  /// Specifies which VMSizes should be allowed while filtering on VMAttributes. Cannot be specified together with excludedVMSizes. Maximum of 10 VM sizes allowed. Optional parameter.
  final pulumi.Input<List<String>?>? allowedVMSizes,

  /// The VM architecture types specified as a list. Must be specified if VMAttributes are specified. Must be compatible with image used.
  required final pulumi.Input<List<String>> architectureTypes,

  /// Specifies whether the VMSize supporting burstable capability should be used to launch instances or not.
  final pulumi.Input<String?>? burstableSupport,

  /// The VM CPU manufacturers specified as a list. Optional parameter.
  final pulumi.Input<List<String>?>? cpuManufacturers,

  /// The range of data disk count specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxIntegerResponse?>? dataDiskCount,

  /// Specifies which VMSizes should be excluded while filtering on VMAttributes. Cannot be specified together with allowedVMSizes. Maximum of 10 VM sizes allowed. Optional parameter.
  final pulumi.Input<List<String>?>? excludedVMSizes,

  /// The hyperV generations specified as a list. Optional parameter.
  final pulumi.Input<List<String>?>? hyperVGenerations,

  /// The local storage disk types specified as a list. LocalStorageSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If localStorageSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<List<String>?>? localStorageDiskTypes,

  /// LocalStorageSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If localStorageSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<VMAttributeMinMaxDoubleResponse?>? localStorageInGiB,

  /// Specifies whether the VMSize supporting local storage should be used to launch instances or not.
  /// Included - Default if not specified as most Azure VMs support local storage.
  final pulumi.Input<String?>? localStorageSupport,

  /// The range of memory specified from Min to Max. Must be specified if VMAttributes are specified, either Min or Max is required if specified.
  required final pulumi.Input<VMAttributeMinMaxDoubleResponse> memoryInGiB,

  /// The range of memory in GiB per vCPU specified from min to max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxDoubleResponse?>? memoryInGiBPerVCpu,

  /// The range of network bandwidth in Mbps specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxDoubleResponse?>? networkBandwidthInMbps,

  /// The range of network interface count specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  final pulumi.Input<VMAttributeMinMaxIntegerResponse?>? networkInterfaceCount,

  /// The range of RDMA (Remote Direct Memory Access) network interface count specified from Min to Max. Optional parameter. Either Min or Max is required if specified.
  /// rdmaSupport should be set to "Included" or "Required" to use this VMAttribute.
  /// If rdmaSupport is "Excluded", this VMAttribute can not be used.
  final pulumi.Input<VMAttributeMinMaxIntegerResponse?>?
  rdmaNetworkInterfaceCount,

  /// Specifies whether the VMSize supporting RDMA (Remote Direct Memory Access) should be used to build launch instances or not.
  final pulumi.Input<String?>? rdmaSupport,

  /// The range of vCpuCount specified from Min to Max. Must be specified if VMAttributes are specified, either Min or Max is required if specified.
  required final pulumi.Input<VMAttributeMinMaxIntegerResponse> vCpuCount,

  /// The VM category specified as a list. Optional parameter.
  final pulumi.Input<List<String>?>? vmCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxIntegerResponse,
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
            VMAttributeMinMaxIntegerResponse,
            Map<String, dynamic>
          >(dataDiskCount, (value) => value.toMap()),
      'excludedVMSizes': ?excludedVMSizes,
      'hyperVGenerations': ?hyperVGenerations,
      'localStorageDiskTypes': ?localStorageDiskTypes,
      'localStorageInGiB':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxDoubleResponse,
            Map<String, dynamic>
          >(localStorageInGiB, (value) => value.toMap()),
      'localStorageSupport': ?localStorageSupport,
      'memoryInGiB':
          pulumi.Input.mapInputValue<
            VMAttributeMinMaxDoubleResponse,
            Map<String, dynamic>
          >(memoryInGiB, (value) => value.toMap()),
      'memoryInGiBPerVCpu':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxDoubleResponse,
            Map<String, dynamic>
          >(memoryInGiBPerVCpu, (value) => value.toMap()),
      'networkBandwidthInMbps':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxDoubleResponse,
            Map<String, dynamic>
          >(networkBandwidthInMbps, (value) => value.toMap()),
      'networkInterfaceCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxIntegerResponse,
            Map<String, dynamic>
          >(networkInterfaceCount, (value) => value.toMap()),
      'rdmaNetworkInterfaceCount':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributeMinMaxIntegerResponse,
            Map<String, dynamic>
          >(rdmaNetworkInterfaceCount, (value) => value.toMap()),
      'rdmaSupport': ?rdmaSupport,
      'vCpuCount':
          pulumi.Input.mapInputValue<
            VMAttributeMinMaxIntegerResponse,
            Map<String, dynamic>
          >(vCpuCount, (value) => value.toMap()),
      'vmCategories': ?vmCategories,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalObjectInput(
        map['acceleratorCount'],
        VMAttributeMinMaxIntegerResponse.fromMap,
      ),
      acceleratorManufacturers: pulumi.decodeOptionalInput(
        map['acceleratorManufacturers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      acceleratorSupport: pulumi.decodeOptionalInput(
        map['acceleratorSupport'],
        pulumi.decodeString,
      ),
      acceleratorTypes: pulumi.decodeOptionalInput(
        map['acceleratorTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedVMSizes: pulumi.decodeOptionalInput(
        map['allowedVMSizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      architectureTypes: pulumi.decodeInput(
        map['architectureTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      burstableSupport: pulumi.decodeOptionalInput(
        map['burstableSupport'],
        pulumi.decodeString,
      ),
      cpuManufacturers: pulumi.decodeOptionalInput(
        map['cpuManufacturers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataDiskCount: pulumi.decodeOptionalObjectInput(
        map['dataDiskCount'],
        VMAttributeMinMaxIntegerResponse.fromMap,
      ),
      excludedVMSizes: pulumi.decodeOptionalInput(
        map['excludedVMSizes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hyperVGenerations: pulumi.decodeOptionalInput(
        map['hyperVGenerations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localStorageDiskTypes: pulumi.decodeOptionalInput(
        map['localStorageDiskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localStorageInGiB: pulumi.decodeOptionalObjectInput(
        map['localStorageInGiB'],
        VMAttributeMinMaxDoubleResponse.fromMap,
      ),
      localStorageSupport: pulumi.decodeOptionalInput(
        map['localStorageSupport'],
        pulumi.decodeString,
      ),
      memoryInGiB: pulumi.decodeObjectInput(
        map['memoryInGiB'],
        VMAttributeMinMaxDoubleResponse.fromMap,
      ),
      memoryInGiBPerVCpu: pulumi.decodeOptionalObjectInput(
        map['memoryInGiBPerVCpu'],
        VMAttributeMinMaxDoubleResponse.fromMap,
      ),
      networkBandwidthInMbps: pulumi.decodeOptionalObjectInput(
        map['networkBandwidthInMbps'],
        VMAttributeMinMaxDoubleResponse.fromMap,
      ),
      networkInterfaceCount: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceCount'],
        VMAttributeMinMaxIntegerResponse.fromMap,
      ),
      rdmaNetworkInterfaceCount: pulumi.decodeOptionalObjectInput(
        map['rdmaNetworkInterfaceCount'],
        VMAttributeMinMaxIntegerResponse.fromMap,
      ),
      rdmaSupport: pulumi.decodeOptionalInput(
        map['rdmaSupport'],
        pulumi.decodeString,
      ),
      vCpuCount: pulumi.decodeObjectInput(
        map['vCpuCount'],
        VMAttributeMinMaxIntegerResponse.fromMap,
      ),
      vmCategories: pulumi.decodeOptionalInput(
        map['vmCategories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
