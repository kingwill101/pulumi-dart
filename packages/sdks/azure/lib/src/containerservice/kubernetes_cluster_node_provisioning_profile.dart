// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterNodeProvisioningProfile({
  /// Specifies whether default node pools should be provisioned automatically. Possible values are `Auto` and `None`. Defaults to `Auto`. At least one of `mode` or `defaultNodePools` must be specified.
  final pulumi.Input<String?>? defaultNodePools,
  final pulumi.Input<String?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultNodePools': ?defaultNodePools,
      'mode': ?mode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultNodePools: pulumi.decodeOptionalInput(
        map['defaultNodePools'],
        pulumi.decodeString,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
    );
  }
}
