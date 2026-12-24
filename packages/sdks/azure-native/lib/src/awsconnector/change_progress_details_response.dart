// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_change_status_enum_value_response.dart';
import 'initiated_by_enum_value_response.dart';

/// Definition of ChangeProgressDetails
class const ChangeProgressDetailsResponse({
  /// &lt;p&gt;The ID of the configuration change.&lt;/p&gt;
  final pulumi.Input<String?>? changeId,

  /// &lt;p&gt;The current status of the configuration change.&lt;/p&gt;
  final pulumi.Input<ConfigChangeStatusEnumValueResponse?>? configChangeStatus,

  /// &lt;p&gt;The IAM principal who initiated the configuration change.&lt;/p&gt;
  final pulumi.Input<InitiatedByEnumValueResponse?>? initiatedBy,

  /// &lt;p&gt;The last time that the configuration change was updated.&lt;/p&gt;
  final pulumi.Input<String?>? lastUpdatedTime,

  /// &lt;p&gt;A message corresponding to the status of the configuration change.&lt;/p&gt;
  final pulumi.Input<String?>? message,

  /// &lt;p&gt;The time that the configuration change was initiated, in Universal Coordinated Time (UTC).&lt;/p&gt;
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeId': ?changeId,
      'configChangeStatus':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigChangeStatusEnumValueResponse,
            Map<String, dynamic>
          >(configChangeStatus, (value) => value.toMap()),
      'initiatedBy':
          ?pulumi.Input.mapOptionalInputValue<
            InitiatedByEnumValueResponse,
            Map<String, dynamic>
          >(initiatedBy, (value) => value.toMap()),
      'lastUpdatedTime': ?lastUpdatedTime,
      'message': ?message,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeId: pulumi.decodeOptionalInput(
        map['changeId'],
        pulumi.decodeString,
      ),
      configChangeStatus: pulumi.decodeOptionalObjectInput(
        map['configChangeStatus'],
        ConfigChangeStatusEnumValueResponse.fromMap,
      ),
      initiatedBy: pulumi.decodeOptionalObjectInput(
        map['initiatedBy'],
        InitiatedByEnumValueResponse.fromMap,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
