// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSearchInstanceSourceParamsWebCrawlerDiscoverOptions({
  /// Maximum link-follow depth from the seed URL.
  final pulumi.Input<double?>? depth,

  /// Follow links that point outside the source domain. Must stay `false` because discover crawls only cover the zone you own.
  final pulumi.Input<bool?>? includeExternalLinks,

  /// Follow links to subdomains of the source host.
  final pulumi.Input<bool?>? includeSubdomains,

  /// Maximum number of pages to crawl (1-100000).
  final pulumi.Input<double?>? limit,

  /// Maximum content age in seconds to accept (0–604800).
  final pulumi.Input<double?>? maxAge,

  /// Where the crawler looks for URLs: 'sitemaps' reads sitemap XML only, 'links' follows page links only, 'all' does both.
  /// Available values: "all", "sitemaps", "links".
  final pulumi.Input<String?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'depth': ?depth,
      'includeExternalLinks': ?includeExternalLinks,
      'includeSubdomains': ?includeSubdomains,
      'limit': ?limit,
      'maxAge': ?maxAge,
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      depth: pulumi.decodeOptionalInput(map['depth'], pulumi.decodeNumber),
      includeExternalLinks: pulumi.decodeOptionalInput(
        map['includeExternalLinks'],
        pulumi.decodeBool,
      ),
      includeSubdomains: pulumi.decodeOptionalInput(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeNumber),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeNumber),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
    );
  }
}
