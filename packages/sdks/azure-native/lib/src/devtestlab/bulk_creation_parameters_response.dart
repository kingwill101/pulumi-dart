// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters for creating multiple virtual machines as a single action.
class const BulkCreationParametersResponse({
  /// The number of virtual machine instances to create.
  final pulumi.Input<int?>? instanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instanceCount': ?instanceCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
