// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_traffic_filter_response.dart';

/// Result data returned by listListAssociatedTrafficFilter.
class const ListListAssociatedTrafficFilterResult({
  /// List of elastic traffic filters in the account
  final List<ElasticTrafficFilterResponse>? rulesets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rulesets': ?switch (rulesets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ElasticTrafficFilterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rulesets: pulumi.decodeOptional(
        map['rulesets'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticTrafficFilterResponse.fromMap,
        ),
      ),
    );
  }
}
