// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipeTargetParametersEcsTaskParametersOverridesEphemeralStorage({
  /// Total amount, in GiB, of ephemeral storage to set for the task. The minimum supported value is 21 GiB and the maximum supported value is 200 GiB.
  required final pulumi.Input<int> sizeInGib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeInGib': sizeInGib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeInGib: pulumi.decodeInput(map['sizeInGib'], pulumi.decodeInt),
    );
  }
}
