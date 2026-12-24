// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for a read pool instance.
class const ReadPoolConfigResponseAlloydbV1alpha({
  /// Read capacity, i.e. number of nodes in a read pool instance.
  required final pulumi.Input<int> nodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeCount': nodeCount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeCount: pulumi.decodeInput(map['nodeCount'], pulumi.decodeInt),
    );
  }
}
