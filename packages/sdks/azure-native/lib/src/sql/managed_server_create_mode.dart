import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the mode of database creation.
///
/// Default: Regular instance creation.
///
/// Restore: Creates an instance by restoring a set of backups to specific point in time. RestorePointInTime and SourceManagedInstanceId must be specified.
enum ManagedServerCreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valuePointInTimeRestore("PointInTimeRestore");

  static ManagedServerCreateMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "PointInTimeRestore" => .valuePointInTimeRestore,
    _ => throw ArgumentError('Unknown ManagedServerCreateMode value: $value'),
  };
}
