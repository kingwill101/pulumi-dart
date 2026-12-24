import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to define build log streaming behavior to Cloud Storage.
enum BuildOptionsLogStreamingOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  streamDefault("STREAM_DEFAULT"),
  streamOn("STREAM_ON"),
  streamOff("STREAM_OFF");

  static BuildOptionsLogStreamingOption fromValue(String value) =>
      switch (value) {
        "STREAM_DEFAULT" => .streamDefault,
        "STREAM_ON" => .streamOn,
        "STREAM_OFF" => .streamOff,
        _ => throw ArgumentError(
          'Unknown BuildOptionsLogStreamingOption value: $value',
        ),
      };
}
