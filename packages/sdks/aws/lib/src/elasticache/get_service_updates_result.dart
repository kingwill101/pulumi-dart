// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_updates_service_update.dart';

/// Result data returned by getServiceUpdates.
class const GetServiceUpdatesResult({
  final String? region,

  /// Set of Service Updates. Each element has the following attributes:
  final List<GetServiceUpdatesServiceUpdate>? serviceUpdates,

  /// Availability of the update. One of `available`, `cancelled`, or `expired`.
  final List<String>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'serviceUpdates': ?switch (serviceUpdates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceUpdatesServiceUpdate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statuses': ?statuses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceUpdates: pulumi.decodeOptional(
        map['serviceUpdates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceUpdatesServiceUpdate.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
