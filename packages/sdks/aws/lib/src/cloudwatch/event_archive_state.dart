// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering EventArchive resources.
class const EventArchiveState({
  /// ARN of the archive.
  final pulumi.Input<String?>? arn,

  /// Description for the archive.
  final pulumi.Input<String?>? description,

  /// Event pattern to use to filter events sent to the archive. By default, it attempts to archive every event received in the `eventSourceArn`.
  final pulumi.Input<String?>? eventPattern,

  /// ARN of the event bus associated with the archive. Only events from this event bus are sent to the archive.
  final pulumi.Input<String?>? eventSourceArn,

  /// Identifier of the AWS KMS customer managed key for EventBridge to use, if you choose to use a customer managed key to encrypt this archive. The identifier can be the key ARN, KeyId, key alias, or key alias ARN.
  final pulumi.Input<String?>? kmsKeyIdentifier,

  /// Name of the archive. The archive name cannot exceed 48 characters.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The maximum number of days to retain events in the new event archive. By default, it archives indefinitely.
  final pulumi.Input<int?>? retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'eventPattern': ?eventPattern,
      'eventSourceArn': ?eventSourceArn,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'name': ?name,
      'region': ?region,
      'retentionDays': ?retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eventPattern: pulumi.decodeOptionalInput(
        map['eventPattern'],
        pulumi.decodeString,
      ),
      eventSourceArn: pulumi.decodeOptionalInput(
        map['eventSourceArn'],
        pulumi.decodeString,
      ),
      kmsKeyIdentifier: pulumi.decodeOptionalInput(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
