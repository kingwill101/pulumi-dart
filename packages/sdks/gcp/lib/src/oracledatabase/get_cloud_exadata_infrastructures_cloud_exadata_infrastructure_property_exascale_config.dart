// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyExascaleConfig({
  /// Available storage size for Exascale in GBs.
  required final pulumi.Input<int> availableStorageSizeGb,

  /// Available storage size for VM storage on Exascale in GBs.
  required final pulumi.Input<int> availableVmStorageSizeGb,

  /// Total storage size needed for Exascale in GBs.
  required final pulumi.Input<int> totalStorageSizeGb,

  /// Storage size needed for VM storage on Exascale in GBs.
  required final pulumi.Input<int> totalVmStorageSizeGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableStorageSizeGb': availableStorageSizeGb,
      'availableVmStorageSizeGb': availableVmStorageSizeGb,
      'totalStorageSizeGb': totalStorageSizeGb,
      'totalVmStorageSizeGb': totalVmStorageSizeGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableStorageSizeGb: pulumi.decodeInput(
        map['availableStorageSizeGb'],
        pulumi.decodeInt,
      ),
      availableVmStorageSizeGb: pulumi.decodeInput(
        map['availableVmStorageSizeGb'],
        pulumi.decodeInt,
      ),
      totalStorageSizeGb: pulumi.decodeInput(
        map['totalStorageSizeGb'],
        pulumi.decodeInt,
      ),
      totalVmStorageSizeGb: pulumi.decodeInput(
        map['totalVmStorageSizeGb'],
        pulumi.decodeInt,
      ),
    );
  }
}
