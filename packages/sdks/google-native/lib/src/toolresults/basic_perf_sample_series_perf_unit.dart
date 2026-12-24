import 'package:pulumi/pulumi.dart' as pulumi;

enum BasicPerfSampleSeriesPerfUnit(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  perfUnitUnspecified("perfUnitUnspecified"),
  kibibyte("kibibyte"),
  percent("percent"),
  bytesPerSecond("bytesPerSecond"),
  framesPerSecond("framesPerSecond"),
  byte("byte");

  static BasicPerfSampleSeriesPerfUnit fromValue(String value) =>
      switch (value) {
        "perfUnitUnspecified" => .perfUnitUnspecified,
        "kibibyte" => .kibibyte,
        "percent" => .percent,
        "bytesPerSecond" => .bytesPerSecond,
        "framesPerSecond" => .framesPerSecond,
        "byte" => .byte,
        _ => throw ArgumentError(
          'Unknown BasicPerfSampleSeriesPerfUnit value: $value',
        ),
      };
}
