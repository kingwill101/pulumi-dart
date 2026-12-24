// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EphemeralStorage
class const EphemeralStorage({
  /// The size of the function's ``/tmp`` directory.
  final pulumi.Input<int?>? size,

  /// The total amount, in GiB, of ephemeral storage to set for the task. The minimum supported value is ``20`` GiB and the maximum supported value is ``200`` GiB.
  final pulumi.Input<int?>? sizeInGiB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'size': ?size, 'sizeInGiB': ?sizeInGiB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      sizeInGiB: pulumi.decodeOptionalInput(map['sizeInGiB'], pulumi.decodeInt),
    );
  }
}
