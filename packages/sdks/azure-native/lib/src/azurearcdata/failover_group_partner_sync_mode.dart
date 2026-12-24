import 'package:pulumi/pulumi.dart' as pulumi;

/// The partner sync mode of the SQL managed instance.
enum FailoverGroupPartnerSyncMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAsync("async"),
  valueSync("sync");

  static FailoverGroupPartnerSyncMode fromValue(String value) =>
      switch (value) {
        "async" => .valueAsync,
        "sync" => .valueSync,
        _ => throw ArgumentError(
          'Unknown FailoverGroupPartnerSyncMode value: $value',
        ),
      };
}
