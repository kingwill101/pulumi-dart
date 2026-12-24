import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how individual filter label matches within the list of filterLabels and contributes toward the overall metadataFilter match. Supported values are: - MATCH_ANY: at least one of the filterLabels must have a matching label in the provided metadata. - MATCH_ALL: all filterLabels must have matching labels in the provided metadata.
enum MetadataFilterFilterMatchCriteriaComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  matchAll("MATCH_ALL"),
  matchAny("MATCH_ANY"),
  notSet("NOT_SET");

  static MetadataFilterFilterMatchCriteriaComputeBeta fromValue(String value) =>
      switch (value) {
        "MATCH_ALL" => .matchAll,
        "MATCH_ANY" => .matchAny,
        "NOT_SET" => .notSet,
        _ => throw ArgumentError(
          'Unknown MetadataFilterFilterMatchCriteriaComputeBeta value: $value',
        ),
      };
}
