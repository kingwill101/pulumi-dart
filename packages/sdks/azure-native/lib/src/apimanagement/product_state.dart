import 'package:pulumi/pulumi.dart' as pulumi;

/// whether product is published or not. Published products are discoverable by users of developer portal. Non published products are visible only to administrators. Default state of Product is notPublished.
enum ProductState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotPublished("notPublished"),
  valuePublished("published");

  static ProductState fromValue(String value) => switch (value) {
    "notPublished" => .valueNotPublished,
    "published" => .valuePublished,
    _ => throw ArgumentError('Unknown ProductState value: $value'),
  };
}
