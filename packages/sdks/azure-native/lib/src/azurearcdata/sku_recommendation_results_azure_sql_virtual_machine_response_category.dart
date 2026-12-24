// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SkuRecommendationResultsAzureSqlVirtualMachineResponseCategory({
  /// Available VM SKUs for the Azure SQL Virtual Machine.
  final pulumi.Input<List<String>?>? availableVmSkus,

  /// The virtual machine family of the target SKU.
  final pulumi.Input<String?>? virtualMachineFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableVmSkus': ?availableVmSkus,
      'virtualMachineFamily': ?virtualMachineFamily,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availableVmSkus: pulumi.decodeOptionalInput(
        map['availableVmSkus'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualMachineFamily: pulumi.decodeOptionalInput(
        map['virtualMachineFamily'],
        pulumi.decodeString,
      ),
    );
  }
}
