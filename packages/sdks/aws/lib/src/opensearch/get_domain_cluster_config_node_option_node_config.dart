// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainClusterConfigNodeOptionNodeConfig({
  /// Number of nodes of a particular node type in the cluster.
  required final pulumi.Input<int> count,

  /// Enabled disabled toggle for off-peak update window
  required final pulumi.Input<bool> enabled,

  /// Instance type of a particular node type in the cluster.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'enabled': enabled, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
