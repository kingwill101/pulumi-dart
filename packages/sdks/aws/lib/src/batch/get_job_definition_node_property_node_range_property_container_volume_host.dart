// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerVolumeHost({
  /// Path on the host container instance that's presented to the container.
  required final pulumi.Input<String> sourcePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sourcePath': sourcePath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourcePath: pulumi.decodeInput(map['sourcePath'], pulumi.decodeString),
    );
  }
}
