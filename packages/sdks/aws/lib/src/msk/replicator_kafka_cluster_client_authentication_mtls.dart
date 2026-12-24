// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatorKafkaClusterClientAuthenticationMtls({
  /// ARN of the AWS Secrets Manager secret that stores the private key and certificate used for mTLS authentication. See [Set up prerequisites for MSK Replicator with self-managed Apache Kafka clusters](https://docs.aws.amazon.com/msk/latest/developerguide/msk-replicator-external-prereqs.html) for the required secret contents and format.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'secretArn': secretArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
