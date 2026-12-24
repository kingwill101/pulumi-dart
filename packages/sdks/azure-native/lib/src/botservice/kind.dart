import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Gets or sets the Kind of the resource.
enum Kind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sdk("sdk"),
  designer("designer"),
  bot("bot"),
  function("function"),
  azurebot("azurebot");

  static Kind fromValue(String value) => switch (value) {
    "sdk" => .sdk,
    "designer" => .designer,
    "bot" => .bot,
    "function" => .function,
    "azurebot" => .azurebot,
    _ => throw ArgumentError('Unknown Kind value: $value'),
  };
}
