// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessMemoryActualManagedMemoryConfiguration({
  /// ARN of the managed memory resource.
  required final pulumi.Input<String> arn,

  /// ARN of the customer-managed KMS key used to encrypt the memory.
  required final pulumi.Input<String> encryptionKeyArn,

  /// Event retention in days.
  required final pulumi.Input<int> eventExpiryDuration,

  /// Set of strategy types enabled.
  required final pulumi.Input<List<String>> strategies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'encryptionKeyArn': encryptionKeyArn,
      'eventExpiryDuration': eventExpiryDuration,
      'strategies': strategies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      encryptionKeyArn: pulumi.decodeInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      eventExpiryDuration: pulumi.decodeInput(
        map['eventExpiryDuration'],
        pulumi.decodeInt,
      ),
      strategies: pulumi.decodeInput(
        map['strategies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
