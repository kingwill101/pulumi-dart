// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatorKafkaClusterAmazonMskCluster({
  /// ARN of an Amazon MSK cluster.
  required final pulumi.Input<String> mskClusterArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mskClusterArn': mskClusterArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mskClusterArn: pulumi.decodeInput(
        map['mskClusterArn'],
        pulumi.decodeString,
      ),
    );
  }
}
