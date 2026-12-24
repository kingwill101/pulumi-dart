// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_endpoint_change_enumeration_activity_response.dart';
import 'cloud_endpoint_last_change_enumeration_status_response.dart';

/// Cloud endpoint change enumeration status object
class const CloudEndpointChangeEnumerationStatusResponse({
  /// Change enumeration activity
  required final pulumi.Input<CloudEndpointChangeEnumerationActivityResponse>
  activity,

  /// Status of last completed change enumeration
  required final pulumi.Input<CloudEndpointLastChangeEnumerationStatusResponse>
  lastEnumerationStatus,

  /// Last updated timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activity':
          pulumi.Input.mapInputValue<
            CloudEndpointChangeEnumerationActivityResponse,
            Map<String, dynamic>
          >(activity, (value) => value.toMap()),
      'lastEnumerationStatus':
          pulumi.Input.mapInputValue<
            CloudEndpointLastChangeEnumerationStatusResponse,
            Map<String, dynamic>
          >(lastEnumerationStatus, (value) => value.toMap()),
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activity: pulumi.decodeObjectInput(
        map['activity'],
        CloudEndpointChangeEnumerationActivityResponse.fromMap,
      ),
      lastEnumerationStatus: pulumi.decodeObjectInput(
        map['lastEnumerationStatus'],
        CloudEndpointLastChangeEnumerationStatusResponse.fromMap,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
