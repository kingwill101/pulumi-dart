// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationWebConfigurationCrawlerConfigurationCrawlerLimits({
  /// Max number of web pages crawled from your source URLs, up to 25,000 pages.
  final pulumi.Input<int?>? maxPages,

  /// Max rate at which pages are crawled, up to 300 per minute per host.
  final pulumi.Input<int?>? rateLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxPages': ?maxPages, 'rateLimit': ?rateLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPages: pulumi.decodeOptionalInput(map['maxPages'], pulumi.decodeInt),
      rateLimit: pulumi.decodeOptionalInput(map['rateLimit'], pulumi.decodeInt),
    );
  }
}
