// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationLogsEncryptionConfiguration({
  /// Strategy for resolving encryption conflicts. Valid values: `ALLOW`, `SKIP`.
  final pulumi.Input<String?>? encryptionConflictResolutionStrategy,

  /// Scope controlling which newly created destination log groups are encrypted with `kmsKeyArn` when `encryptionStrategy` is `CUSTOMER_MANAGED`. Valid values: `ENCRYPTED_SOURCE_ONLY` (default), `NEW_DESTINATION_LOG_GROUPS`. Not valid when `encryptionStrategy` is `AWS_OWNED`.
  final pulumi.Input<String?>? encryptionScope,

  /// Encryption strategy for logs. Valid values: `AWS_OWNED`, `CUSTOMER_MANAGED`.
  required final pulumi.Input<String> encryptionStrategy,

  /// ARN of the KMS key to use for encryption when `encryptionStrategy` is `CUSTOMER_MANAGED`.
  final pulumi.Input<String?>? kmsKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionConflictResolutionStrategy':
          ?encryptionConflictResolutionStrategy,
      'encryptionScope': ?encryptionScope,
      'encryptionStrategy': encryptionStrategy,
      'kmsKeyArn': ?kmsKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionConflictResolutionStrategy: pulumi.decodeOptionalInput(
        map['encryptionConflictResolutionStrategy'],
        pulumi.decodeString,
      ),
      encryptionScope: pulumi.decodeOptionalInput(
        map['encryptionScope'],
        pulumi.decodeString,
      ),
      encryptionStrategy: pulumi.decodeInput(
        map['encryptionStrategy'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
