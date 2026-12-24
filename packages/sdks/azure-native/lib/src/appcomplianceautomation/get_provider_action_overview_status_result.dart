// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_item_response.dart';

/// Result data returned by getProviderActionOverviewStatus.
class const GetProviderActionOverviewStatusResult({
  /// List of different status items.
  final List<StatusItemResponse>? statusList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'statusList': ?switch (statusList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StatusItemResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      statusList: pulumi.decodeOptional(
        map['statusList'],
        (value) => pulumi.decodeObjectList(value, StatusItemResponse.fromMap),
      ),
    );
  }
}
