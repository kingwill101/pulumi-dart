// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionSalesforceDataCloudCrossCloudCacheOptions({
  /// Whether cross-cloud caching is enabled for queries through BigQuery.
  /// When enabled, read data and metadata are cached, which can improve performance
  /// and reduce network egress costs for cross-cloud queries.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
