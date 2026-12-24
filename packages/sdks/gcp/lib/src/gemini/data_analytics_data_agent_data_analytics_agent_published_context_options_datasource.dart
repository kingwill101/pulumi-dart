// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptionsDatasource({
  /// Optional. Limits the bytes billed for each BigQuery query job.
  final pulumi.Input<int?>? bigQueryMaxBilledBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bigQueryMaxBilledBytes': ?bigQueryMaxBilledBytes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryMaxBilledBytes: pulumi.decodeOptionalInput(
        map['bigQueryMaxBilledBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
