import 'package:pulumi/pulumi.dart' as pulumi;

/// The direction pipeline to filter approved schemas.
enum ListApprovedSchemasDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSend("Send"),
  valueReceive("Receive");

  static ListApprovedSchemasDirection fromValue(String value) =>
      switch (value) {
        "Send" => .valueSend,
        "Receive" => .valueReceive,
        _ => throw ArgumentError(
          'Unknown ListApprovedSchemasDirection value: $value',
        ),
      };
}
