// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreHarnessMemoryManagedMemoryConfiguration({
  /// ARN of the managed memory resource.
  final pulumi.Input<String?>? arn,

  /// ARN of the customer-managed KMS key used to encrypt the memory.
  final pulumi.Input<String?>? encryptionKeyArn,

  /// Event retention in days.
  final pulumi.Input<int?>? eventExpiryDuration,

  /// Set of strategy types enabled.
  final pulumi.Input<List<String>?>? strategies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'encryptionKeyArn': ?encryptionKeyArn,
      'eventExpiryDuration': ?eventExpiryDuration,
      'strategies': ?strategies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
      eventExpiryDuration: pulumi.decodeOptionalInput(
        map['eventExpiryDuration'],
        pulumi.decodeInt,
      ),
      strategies: pulumi.decodeOptionalInput(
        map['strategies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
