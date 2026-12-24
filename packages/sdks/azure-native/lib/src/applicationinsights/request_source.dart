import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes what tool created this Application Insights component. Customers using this API should set this to the default 'rest'.
enum RequestSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  rest("rest");

  static RequestSource fromValue(String value) => switch (value) {
    "rest" => .rest,
    _ => throw ArgumentError('Unknown RequestSource value: $value'),
  };
}
