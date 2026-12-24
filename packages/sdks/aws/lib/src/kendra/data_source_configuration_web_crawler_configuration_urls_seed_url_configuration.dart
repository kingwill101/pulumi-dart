// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceConfigurationWebCrawlerConfigurationUrlsSeedUrlConfiguration({
  /// List of seed or starting point URLs of the websites you want to crawl. The list can include a maximum of `100` seed URLs. Array Members: Minimum number of `0` items. Maximum number of `100` items. Length Constraints: Minimum length of `1`. Maximum length of `2048`.
  required final pulumi.Input<List<String>> seedUrls,

  /// Default mode is set to `HOST_ONLY`. Valid values are `EVERYTHING`, `HOST_ONLY`, and `SUBDOMAINS`. `HOST_ONLY` crawls only the website host names. For example, if the seed URL is `"abc.example.com"`, then only URLs with host name `"abc.example.com"` are crawled. `SUBDOMAINS` crawls the website host names with subdomains. For example, if the seed URL is `"abc.example.com"`, then `"a.abc.example.com"` and `"b.abc.example.com"` are also crawled. `EVERYTHING` crawls the website host names with subdomains and other domains that the webpages link to.
  final pulumi.Input<String?>? webCrawlerMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'seedUrls': seedUrls,
      'webCrawlerMode': ?webCrawlerMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      seedUrls: pulumi.decodeInput(
        map['seedUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      webCrawlerMode: pulumi.decodeOptionalInput(
        map['webCrawlerMode'],
        pulumi.decodeString,
      ),
    );
  }
}
