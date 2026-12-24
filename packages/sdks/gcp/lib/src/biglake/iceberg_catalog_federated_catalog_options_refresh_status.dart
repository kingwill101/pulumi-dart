// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iceberg_catalog_federated_catalog_options_refresh_status_status.dart';

class const IcebergCatalogFederatedCatalogOptionsRefreshStatus({
  /// Output only. The end time of the most recent refresh.
  final pulumi.Input<String?>? endTime,

  /// Output only. The start time of the most recent refresh.
  final pulumi.Input<String?>? startTime,

  /// Output only. The error result of the last failed refresh, if any.
  final pulumi.Input<
    List<IcebergCatalogFederatedCatalogOptionsRefreshStatusStatus>?
  >?
  statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'startTime': ?startTime,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<IcebergCatalogFederatedCatalogOptionsRefreshStatusStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  IcebergCatalogFederatedCatalogOptionsRefreshStatusStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeObjectList(
          value,
          IcebergCatalogFederatedCatalogOptionsRefreshStatusStatus.fromMap,
        ),
      ),
    );
  }
}
