// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationMonitoringConfigurationManagedPersistenceMonitoringConfiguration({
  /// Enables managed log persistence for monitoring logs.
  final pulumi.Input<bool?>? enabled,

  /// The KMS key ARN to encrypt the logs stored in managed persistence.
  final pulumi.Input<String?>? encryptionKeyArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'encryptionKeyArn': ?encryptionKeyArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryptionKeyArn: pulumi.decodeOptionalInput(
        map['encryptionKeyArn'],
        pulumi.decodeString,
      ),
    );
  }
}
