// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Target space allocation properties.
class const StorageTargetSpaceAllocationResponse({
  /// The percentage of cache space allocated for this storage target
  final pulumi.Input<int?>? allocationPercentage,

  /// Name of the storage target.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationPercentage': ?allocationPercentage,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationPercentage: pulumi.decodeOptionalInput(
        map['allocationPercentage'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
