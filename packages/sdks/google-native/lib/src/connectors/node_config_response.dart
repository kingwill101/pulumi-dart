// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Node configuration for the connection.
class const NodeConfigResponse({
  /// Maximum number of nodes in the runtime nodes.
  required final pulumi.Input<int> maxNodeCount,

  /// Minimum number of nodes in the runtime nodes.
  required final pulumi.Input<int> minNodeCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxNodeCount': maxNodeCount,
      'minNodeCount': minNodeCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxNodeCount: pulumi.decodeInput(map['maxNodeCount'], pulumi.decodeInt),
      minNodeCount: pulumi.decodeInput(map['minNodeCount'], pulumi.decodeInt),
    );
  }
}
