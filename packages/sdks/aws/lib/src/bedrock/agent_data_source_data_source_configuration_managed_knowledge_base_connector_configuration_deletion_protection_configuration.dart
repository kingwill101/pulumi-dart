// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationDeletionProtectionConfiguration({
  /// Enable or disable deletion protection for the connector. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> deletionProtectionStatus,

  /// Maximum percentage of documents that a sync job can delete from your index.
  final pulumi.Input<int?>? deletionProtectionThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionProtectionStatus': deletionProtectionStatus,
      'deletionProtectionThreshold': ?deletionProtectionThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionProtectionStatus: pulumi.decodeInput(
        map['deletionProtectionStatus'],
        pulumi.decodeString,
      ),
      deletionProtectionThreshold: pulumi.decodeOptionalInput(
        map['deletionProtectionThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
