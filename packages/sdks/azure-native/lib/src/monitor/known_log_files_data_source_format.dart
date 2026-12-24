import 'package:pulumi/pulumi.dart' as pulumi;

/// The data format of the log files
enum KnownLogFilesDataSourceFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueText("text");

  static KnownLogFilesDataSourceFormat fromValue(String value) =>
      switch (value) {
        "text" => .valueText,
        _ => throw ArgumentError(
          'Unknown KnownLogFilesDataSourceFormat value: $value',
        ),
      };
}
