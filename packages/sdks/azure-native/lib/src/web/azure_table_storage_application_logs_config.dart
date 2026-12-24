// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_level.dart';

/// Application logs to Azure table storage configuration.
class const AzureTableStorageApplicationLogsConfig({
  /// Log level.
  final pulumi.Input<LogLevel?>? level,

  /// SAS URL to an Azure table with add/query/delete permissions.
  required final pulumi.Input<String> sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'level': ?pulumi.Input.mapOptionalInputValue<LogLevel, String>(
        level,
        (value) => value.wireValue,
      ),
      'sasUrl': sasUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeEnumOptionalInput(map['level'], LogLevel.fromValue),
      sasUrl: pulumi.decodeInput(map['sasUrl'], pulumi.decodeString),
    );
  }
}
