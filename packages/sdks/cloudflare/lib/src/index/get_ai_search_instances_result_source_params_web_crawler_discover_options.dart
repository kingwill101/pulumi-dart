// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstancesResultSourceParamsWebCrawlerDiscoverOptions({
  required final pulumi.Input<double> depth,
  required final pulumi.Input<bool> includeExternalLinks,
  required final pulumi.Input<bool> includeSubdomains,

  /// Maximum number of pages to crawl. New values have a maximum of 100000; instances configured before that cap may report a higher stored value, which the crawler clamps at run time.
  required final pulumi.Input<double> limit,
  required final pulumi.Input<double> maxAge,

  /// Available values: "all", "sitemaps", "links".
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'depth': depth,
      'includeExternalLinks': includeExternalLinks,
      'includeSubdomains': includeSubdomains,
      'limit': limit,
      'maxAge': maxAge,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      depth: pulumi.decodeInput(map['depth'], pulumi.decodeNumber),
      includeExternalLinks: pulumi.decodeInput(
        map['includeExternalLinks'],
        pulumi.decodeBool,
      ),
      includeSubdomains: pulumi.decodeInput(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeNumber),
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeNumber),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
