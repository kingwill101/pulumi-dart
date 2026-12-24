// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMasterAuthorizedNetworksConfigCidrBlock({
  /// External network that can access Kubernetes master through HTTPS.
  /// Must be specified in CIDR notation.
  required final pulumi.Input<String> cidrBlock,

  /// Field for users to identify CIDR blocks.
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': cidrBlock,
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}
