// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recorder_status_enum_value_response.dart';

/// Definition of awsConfigServiceConfigurationRecorderStatus
class const AwsConfigServiceConfigurationRecorderStatusPropertiesResponse({
  /// &lt;p&gt;The latest error code from when the recorder last failed.&lt;/p&gt;
  final pulumi.Input<String?>? lastErrorCode,

  /// &lt;p&gt;The latest error message from when the recorder last failed.&lt;/p&gt;
  final pulumi.Input<String?>? lastErrorMessage,

  /// &lt;p&gt;The time the recorder was last started.&lt;/p&gt;
  final pulumi.Input<String?>? lastStartTime,

  /// &lt;p&gt;The status of the latest recording event processed by the recorder.&lt;/p&gt;
  final pulumi.Input<RecorderStatusEnumValueResponse?>? lastStatus,

  /// &lt;p&gt;The time of the latest change in status of an recording event processed by the recorder.&lt;/p&gt;
  final pulumi.Input<String?>? lastStatusChangeTime,

  /// &lt;p&gt;The time the recorder was last stopped.&lt;/p&gt;
  final pulumi.Input<String?>? lastStopTime,

  /// &lt;p&gt;The name of the configuration recorder.&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// &lt;p&gt;Specifies whether or not the recorder is currently recording.&lt;/p&gt;
  final pulumi.Input<bool?>? recording,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastErrorCode': ?lastErrorCode,
      'lastErrorMessage': ?lastErrorMessage,
      'lastStartTime': ?lastStartTime,
      'lastStatus':
          ?pulumi.Input.mapOptionalInputValue<
            RecorderStatusEnumValueResponse,
            Map<String, dynamic>
          >(lastStatus, (value) => value.toMap()),
      'lastStatusChangeTime': ?lastStatusChangeTime,
      'lastStopTime': ?lastStopTime,
      'name': ?name,
      'recording': ?recording,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastErrorCode: pulumi.decodeOptionalInput(
        map['lastErrorCode'],
        pulumi.decodeString,
      ),
      lastErrorMessage: pulumi.decodeOptionalInput(
        map['lastErrorMessage'],
        pulumi.decodeString,
      ),
      lastStartTime: pulumi.decodeOptionalInput(
        map['lastStartTime'],
        pulumi.decodeString,
      ),
      lastStatus: pulumi.decodeOptionalObjectInput(
        map['lastStatus'],
        RecorderStatusEnumValueResponse.fromMap,
      ),
      lastStatusChangeTime: pulumi.decodeOptionalInput(
        map['lastStatusChangeTime'],
        pulumi.decodeString,
      ),
      lastStopTime: pulumi.decodeOptionalInput(
        map['lastStopTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recording: pulumi.decodeOptionalInput(
        map['recording'],
        pulumi.decodeBool,
      ),
    );
  }
}
