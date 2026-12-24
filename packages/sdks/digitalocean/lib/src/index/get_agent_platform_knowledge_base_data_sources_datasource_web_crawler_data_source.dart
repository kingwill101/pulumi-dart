// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformKnowledgeBaseDataSourcesDatasourceWebCrawlerDataSource({
  /// The base URL to crawl
  final pulumi.Input<String?>? baseUrl,

  /// Options for specifying how URLs found on pages should be handled.
  /// - UNKNOWN: Default unknown value
  /// - SCOPED: Only include the base URL.
  /// - PATH: Crawl the base URL and linked pages within the URL path.
  /// - DOMAIN: Crawl the base URL and linked pages within the same domain.
  /// - SUBDOMAINS: Crawl the base URL and linked pages for any subdomain.
  final pulumi.Input<String?>? crawlingOption,

  /// Whether to embed media content
  final pulumi.Input<bool?>? embedMedia,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': ?baseUrl,
      'crawlingOption': ?crawlingOption,
      'embedMedia': ?embedMedia,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
      crawlingOption: pulumi.decodeOptionalInput(
        map['crawlingOption'],
        pulumi.decodeString,
      ),
      embedMedia: pulumi.decodeOptionalInput(
        map['embedMedia'],
        pulumi.decodeBool,
      ),
    );
  }
}
