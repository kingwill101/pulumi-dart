// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterConfigurationInfo({
  /// ARN of the MSK Configuration to use in the cluster.
  required final pulumi.Input<String> arn,

  /// Revision of the MSK Configuration to use in the cluster.
  required final pulumi.Input<int> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'revision': revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
    );
  }
}
