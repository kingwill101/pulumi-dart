import 'package:pulumi/pulumi.dart' as pulumi;

/// The processing mode of the job. The default is `PROCESSING_MODE_INTERACTIVE`.
enum JobMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  processingModeUnspecified("PROCESSING_MODE_UNSPECIFIED"),
  processingModeInteractive("PROCESSING_MODE_INTERACTIVE"),
  processingModeBatch("PROCESSING_MODE_BATCH");

  static JobMode fromValue(String value) => switch (value) {
    "PROCESSING_MODE_UNSPECIFIED" => .processingModeUnspecified,
    "PROCESSING_MODE_INTERACTIVE" => .processingModeInteractive,
    "PROCESSING_MODE_BATCH" => .processingModeBatch,
    _ => throw ArgumentError('Unknown JobMode value: $value'),
  };
}
