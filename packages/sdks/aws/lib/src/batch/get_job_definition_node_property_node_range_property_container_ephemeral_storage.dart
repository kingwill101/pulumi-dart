// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerEphemeralStorage({
  /// Total amount, in GiB, of ephemeral storage to set for the task.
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
