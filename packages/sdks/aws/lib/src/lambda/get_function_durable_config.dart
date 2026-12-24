// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionDurableConfig({
  /// Maximum execution time in seconds for the durable function.
  required final pulumi.Input<int> executionTimeout,

  /// ARN of the KMS key used to encrypt the durable function's execution state.
  required final pulumi.Input<String> kmsKeyArn,

  /// Number of days to retain the function's execution state.
  required final pulumi.Input<int> retentionPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionTimeout': executionTimeout,
      'kmsKeyArn': kmsKeyArn,
      'retentionPeriod': retentionPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionTimeout: pulumi.decodeInput(
        map['executionTimeout'],
        pulumi.decodeInt,
      ),
      kmsKeyArn: pulumi.decodeInput(map['kmsKeyArn'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
    );
  }
}
