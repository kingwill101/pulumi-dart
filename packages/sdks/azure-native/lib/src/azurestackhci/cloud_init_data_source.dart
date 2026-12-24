import 'package:pulumi/pulumi.dart' as pulumi;

/// Datasource for the gallery image when provisioning with cloud-init [NoCloud, Azure]
enum CloudInitDataSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  noCloud("NoCloud"),
  azure("Azure");

  static CloudInitDataSource fromValue(String value) => switch (value) {
    "NoCloud" => .noCloud,
    "Azure" => .azure,
    _ => throw ArgumentError('Unknown CloudInitDataSource value: $value'),
  };
}
