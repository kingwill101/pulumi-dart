import 'package:pulumi/pulumi.dart' as pulumi;

enum PulumiOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  update("update"),
  preview("preview"),
  refresh("refresh"),
  destroy("destroy");

  static PulumiOperation fromValue(String value) => switch (value) {
    "update" => .update,
    "preview" => .preview,
    "refresh" => .refresh,
    "destroy" => .destroy,
    _ => throw ArgumentError('Unknown PulumiOperation value: $value'),
  };
}
