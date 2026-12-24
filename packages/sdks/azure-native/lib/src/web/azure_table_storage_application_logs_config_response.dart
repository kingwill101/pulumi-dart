// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Application logs to Azure table storage configuration.
class const AzureTableStorageApplicationLogsConfigResponse({
  /// Log level.
  final pulumi.Input<String?>? level,

  /// SAS URL to an Azure table with add/query/delete permissions.
  required final pulumi.Input<String> sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level, 'sasUrl': sasUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
      sasUrl: pulumi.decodeInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
