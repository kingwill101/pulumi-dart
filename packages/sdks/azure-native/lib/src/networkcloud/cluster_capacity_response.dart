// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterCapacityResponse({
  /// The remaining appliance-based storage in GB available for workload use. Measured in gibibytes.
  final pulumi.Input<double?>? availableApplianceStorageGB,

  /// The remaining number of cores that are available in this cluster for workload use.
  final pulumi.Input<double?>? availableCoreCount,

  /// The remaining machine or host-based storage in GB available for workload use. Measured in gibibytes.
  final pulumi.Input<double?>? availableHostStorageGB,

  /// The remaining memory in GB that are available in this cluster for workload use. Measured in gibibytes.
  final pulumi.Input<double?>? availableMemoryGB,

  /// The total appliance-based storage in GB supported by this cluster for workload use. Measured in gibibytes.
  final pulumi.Input<double?>? totalApplianceStorageGB,

  /// The total number of cores that are supported by this cluster for workload use.
  final pulumi.Input<double?>? totalCoreCount,

  /// The total machine or host-based storage in GB supported by this cluster for workload use. Measured in gibibytes.
  final pulumi.Input<double?>? totalHostStorageGB,

  /// The total memory supported by this cluster for workload use. Measured in gibibytes.
  final pulumi.Input<double?>? totalMemoryGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableApplianceStorageGB': ?availableApplianceStorageGB,
      'availableCoreCount': ?availableCoreCount,
      'availableHostStorageGB': ?availableHostStorageGB,
      'availableMemoryGB': ?availableMemoryGB,
      'totalApplianceStorageGB': ?totalApplianceStorageGB,
      'totalCoreCount': ?totalCoreCount,
      'totalHostStorageGB': ?totalHostStorageGB,
      'totalMemoryGB': ?totalMemoryGB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableApplianceStorageGB: pulumi.decodeOptionalInput(
        map['availableApplianceStorageGB'],
        pulumi.decodeNumber,
      ),
      availableCoreCount: pulumi.decodeOptionalInput(
        map['availableCoreCount'],
        pulumi.decodeNumber,
      ),
      availableHostStorageGB: pulumi.decodeOptionalInput(
        map['availableHostStorageGB'],
        pulumi.decodeNumber,
      ),
      availableMemoryGB: pulumi.decodeOptionalInput(
        map['availableMemoryGB'],
        pulumi.decodeNumber,
      ),
      totalApplianceStorageGB: pulumi.decodeOptionalInput(
        map['totalApplianceStorageGB'],
        pulumi.decodeNumber,
      ),
      totalCoreCount: pulumi.decodeOptionalInput(
        map['totalCoreCount'],
        pulumi.decodeNumber,
      ),
      totalHostStorageGB: pulumi.decodeOptionalInput(
        map['totalHostStorageGB'],
        pulumi.decodeNumber,
      ),
      totalMemoryGB: pulumi.decodeOptionalInput(
        map['totalMemoryGB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
