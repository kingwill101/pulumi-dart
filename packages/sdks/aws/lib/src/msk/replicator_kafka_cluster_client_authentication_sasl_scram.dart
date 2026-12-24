// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicatorKafkaClusterClientAuthenticationSaslScram({
  /// SASL/SCRAM mechanism used for authentication. Valid values are `SHA256` and `SHA512`.
  required final pulumi.Input<String> mechanism,

  /// ARN of the AWS Secrets Manager secret that stores the credentials used for SASL/SCRAM authentication. See [Set up prerequisites for MSK Replicator with self-managed Apache Kafka clusters](https://docs.aws.amazon.com/msk/latest/developerguide/msk-replicator-external-prereqs.html) for the required secret contents and format.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mechanism': mechanism, 'secretArn': secretArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mechanism: pulumi.decodeInput(map['mechanism'], pulumi.decodeString),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
