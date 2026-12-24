import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of paging
enum RestApiPollerRequestPagingKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueLinkHeader("LinkHeader"),
  valueNextPageToken("NextPageToken"),
  valueNextPageUrl("NextPageUrl"),
  valuePersistentToken("PersistentToken"),
  valuePersistentLinkHeader("PersistentLinkHeader"),
  valueOffset("Offset"),
  valueCountBasedPaging("CountBasedPaging");

  static RestApiPollerRequestPagingKind fromValue(String value) =>
      switch (value) {
        "LinkHeader" => .valueLinkHeader,
        "NextPageToken" => .valueNextPageToken,
        "NextPageUrl" => .valueNextPageUrl,
        "PersistentToken" => .valuePersistentToken,
        "PersistentLinkHeader" => .valuePersistentLinkHeader,
        "Offset" => .valueOffset,
        "CountBasedPaging" => .valueCountBasedPaging,
        _ => throw ArgumentError(
          'Unknown RestApiPollerRequestPagingKind value: $value',
        ),
      };
}
