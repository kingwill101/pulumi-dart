// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EphemeralStorage
class const EphemeralStorageResponse({
  /// The total amount, in GiB, of ephemeral storage to set for the task. The minimum supported value is ``20`` GiB and the maximum supported value is ``200`` GiB.
  final pulumi.Input<int?>? sizeInGiB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeInGiB': ?sizeInGiB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeInGiB: pulumi.decodeOptionalInput(map['sizeInGiB'], pulumi.decodeInt),
    );
  }
}
