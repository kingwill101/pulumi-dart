import 'package:pulumi/pulumi.dart' as pulumi;

/// The write behavior for the operation. Default is Bulk Insert.
enum AzurePostgreSqlWriteMethodEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bulkInsert("BulkInsert"),
  copyCommand("CopyCommand"),
  upsert("Upsert");

  static AzurePostgreSqlWriteMethodEnum fromValue(String value) =>
      switch (value) {
        "BulkInsert" => .bulkInsert,
        "CopyCommand" => .copyCommand,
        "Upsert" => .upsert,
        _ => throw ArgumentError(
          'Unknown AzurePostgreSqlWriteMethodEnum value: $value',
        ),
      };
}
