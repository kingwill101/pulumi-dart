// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstanceSourceParamsWebCrawlerDiscoverOptions({
  /// Maximum link-follow depth from the seed URL.
  required final pulumi.Input<double> depth,

  /// Follow links that point outside the source domain. Must stay `false` because discover crawls only cover the zone you own.
  required final pulumi.Input<bool> includeExternalLinks,

  /// Follow links to subdomains of the source host.
  required final pulumi.Input<bool> includeSubdomains,

  /// Maximum number of pages to crawl (1-100000).
  required final pulumi.Input<double> limit,

  /// Maximum content age in seconds to accept (0–604800).
  required final pulumi.Input<double> maxAge,

  /// Where the crawler looks for URLs: 'sitemaps' reads sitemap XML only, 'links' follows page links only, 'all' does both.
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
