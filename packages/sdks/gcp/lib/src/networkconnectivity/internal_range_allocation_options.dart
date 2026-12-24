// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InternalRangeAllocationOptions({
  /// Optional. Sets the strategy used to automatically find a free range of a size given by prefixLength. Can be set only when trying to create a reservation that automatically finds the free range to reserve.
  /// Possible values are: `RANDOM`, `FIRST_AVAILABLE`, `RANDOM_FIRST_N_AVAILABLE`, `FIRST_SMALLEST_FITTING`.
  final pulumi.Input<String?>? allocationStrategy,

  /// Must be set when allocationStrategy is RANDOM_FIRST_N_AVAILABLE, otherwise must remain unset. Defines the size of the set of free ranges from which RANDOM_FIRST_N_AVAILABLE strategy randomy selects one,
  /// in other words it sets the N in the RANDOM_FIRST_N_AVAILABLE.
  final pulumi.Input<int?>? firstAvailableRangesLookupSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'firstAvailableRangesLookupSize': ?firstAvailableRangesLookupSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      firstAvailableRangesLookupSize: pulumi.decodeOptionalInput(
        map['firstAvailableRangesLookupSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
