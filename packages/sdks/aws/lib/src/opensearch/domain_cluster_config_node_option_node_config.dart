// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainClusterConfigNodeOptionNodeConfig({
  /// Number of nodes of a particular node type in the cluster.
  final pulumi.Input<int?>? count,

  /// Whether a particular node type is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Instance type of a particular node type in the cluster.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'enabled': ?enabled,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
