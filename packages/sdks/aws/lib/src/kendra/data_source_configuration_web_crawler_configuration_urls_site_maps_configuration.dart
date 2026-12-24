// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceConfigurationWebCrawlerConfigurationUrlsSiteMapsConfiguration({
  /// List of sitemap URLs of the websites you want to crawl. The list can include a maximum of `3` sitemap URLs.
  required final pulumi.Input<List<String>> siteMaps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'siteMaps': siteMaps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      siteMaps: pulumi.decodeInput(
        map['siteMaps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
