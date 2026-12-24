// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNodePoolNodeConfigConfidentialNodes({
  /// Defines the type of technology used
  /// by the confidential node.
  final pulumi.Input<String?>? confidentialInstanceType,

  /// Enable Confidential GKE Nodes for this cluster, to
  /// enforce encryption of data in-use.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidentialInstanceType': ?confidentialInstanceType,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidentialInstanceType: pulumi.decodeOptionalInput(
        map['confidentialInstanceType'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
