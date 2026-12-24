// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSupportedInstanceTypesSupportedInstanceType({
  /// CPU architecture.
  required final pulumi.Input<String> architecture,

  /// Indicates whether the instance type supports Amazon EBS optimization.
  required final pulumi.Input<bool> ebsOptimizedAvailable,

  /// Indicates whether the instance type uses Amazon EBS optimization by default.
  required final pulumi.Input<bool> ebsOptimizedByDefault,

  /// Indicates whether the instance type only supports Amazon EBS.
  required final pulumi.Input<bool> ebsStorageOnly,

  /// The Amazon EC2 family and generation for the instance type.
  required final pulumi.Input<String> instanceFamilyId,

  /// Indicates whether the instance type only supports 64-bit architecture.
  required final pulumi.Input<bool> is64BitsOnly,

  /// Memory that is available to Amazon EMR from the instance type.
  required final pulumi.Input<double> memoryGb,

  /// Number of disks for the instance type.
  required final pulumi.Input<int> numberOfDisks,

  /// Storage capacity of the instance type.
  required final pulumi.Input<int> storageGb,

  /// Amazon EC2 instance type. For example, `m5.xlarge`.
  required final pulumi.Input<String> type,

  /// The number of vCPUs available for the instance type.
  required final pulumi.Input<int> vcpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'ebsOptimizedAvailable': ebsOptimizedAvailable,
      'ebsOptimizedByDefault': ebsOptimizedByDefault,
      'ebsStorageOnly': ebsStorageOnly,
      'instanceFamilyId': instanceFamilyId,
      'is64BitsOnly': is64BitsOnly,
      'memoryGb': memoryGb,
      'numberOfDisks': numberOfDisks,
      'storageGb': storageGb,
      'type': type,
      'vcpu': vcpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      ebsOptimizedAvailable: pulumi.decodeInput(
        map['ebsOptimizedAvailable'],
        pulumi.decodeBool,
      ),
      ebsOptimizedByDefault: pulumi.decodeInput(
        map['ebsOptimizedByDefault'],
        pulumi.decodeBool,
      ),
      ebsStorageOnly: pulumi.decodeInput(
        map['ebsStorageOnly'],
        pulumi.decodeBool,
      ),
      instanceFamilyId: pulumi.decodeInput(
        map['instanceFamilyId'],
        pulumi.decodeString,
      ),
      is64BitsOnly: pulumi.decodeInput(map['is64BitsOnly'], pulumi.decodeBool),
      memoryGb: pulumi.decodeInput(map['memoryGb'], pulumi.decodeNumber),
      numberOfDisks: pulumi.decodeInput(map['numberOfDisks'], pulumi.decodeInt),
      storageGb: pulumi.decodeInput(map['storageGb'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vcpu: pulumi.decodeInput(map['vcpu'], pulumi.decodeInt),
    );
  }
}
