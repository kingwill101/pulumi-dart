import 'package:pulumi/pulumi.dart' as pulumi;

/// Available cluster add-on features
enum ManagedClusterAddOnFeature(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDnsService("DnsService"),
  valueBackupRestoreService("BackupRestoreService"),
  valueResourceMonitorService("ResourceMonitorService");

  static ManagedClusterAddOnFeature fromValue(String value) => switch (value) {
    "DnsService" => .valueDnsService,
    "BackupRestoreService" => .valueBackupRestoreService,
    "ResourceMonitorService" => .valueResourceMonitorService,
    _ => throw ArgumentError(
      'Unknown ManagedClusterAddOnFeature value: $value',
    ),
  };
}
