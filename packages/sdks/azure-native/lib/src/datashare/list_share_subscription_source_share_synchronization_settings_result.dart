// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_source_synchronization_setting_response.dart';

/// Result data returned by listShareSubscriptionSourceShareSynchronizationSettings.
class const ListShareSubscriptionSourceShareSynchronizationSettingsResult({
  /// The Url of next result page.
  final String? nextLink,

  /// Collection of items of type DataTransferObjects.
  final List<ScheduledSourceSynchronizationSettingResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ScheduledSourceSynchronizationSettingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledSourceSynchronizationSettingResponse.fromMap,
        ),
      ),
    );
  }
}
