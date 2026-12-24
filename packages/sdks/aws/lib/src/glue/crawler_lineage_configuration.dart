// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerLineageConfiguration({
  /// Whether data lineage is enabled for the crawler. Valid values are: `ENABLE` and `DISABLE`. Default value is `DISABLE`.
  final pulumi.Input<String?>? crawlerLineageSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'crawlerLineageSettings': ?crawlerLineageSettings};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlerLineageSettings: pulumi.decodeOptionalInput(
        map['crawlerLineageSettings'],
        pulumi.decodeString,
      ),
    );
  }
}
