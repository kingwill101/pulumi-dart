// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'point_in_time_recovery_status_enum_value_response.dart';

/// Definition of PointInTimeRecoveryDescription
class const PointInTimeRecoveryDescriptionResponse({
  /// &lt;p&gt;Specifies the earliest point in time you can restore your table to. You can restore your table to any point in time during the last 35 days. &lt;/p&gt;
  final pulumi.Input<String?>? earliestRestorableDateTime,

  /// &lt;p&gt; &lt;code&gt;LatestRestorableDateTime&lt;/code&gt; is typically 5 minutes before the current time. &lt;/p&gt;
  final pulumi.Input<String?>? latestRestorableDateTime,

  /// &lt;p&gt;The current state of point in time recovery:&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;ENABLED&lt;/code&gt; - Point in time recovery is enabled.&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt; &lt;code&gt;DISABLED&lt;/code&gt; - Point in time recovery is disabled.&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt;
  final pulumi.Input<PointInTimeRecoveryStatusEnumValueResponse?>?
  pointInTimeRecoveryStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'earliestRestorableDateTime': ?earliestRestorableDateTime,
      'latestRestorableDateTime': ?latestRestorableDateTime,
      'pointInTimeRecoveryStatus':
          ?pulumi.Input.mapOptionalInputValue<
            PointInTimeRecoveryStatusEnumValueResponse,
            Map<String, dynamic>
          >(pointInTimeRecoveryStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      earliestRestorableDateTime: pulumi.decodeOptionalInput(
        map['earliestRestorableDateTime'],
        pulumi.decodeString,
      ),
      latestRestorableDateTime: pulumi.decodeOptionalInput(
        map['latestRestorableDateTime'],
        pulumi.decodeString,
      ),
      pointInTimeRecoveryStatus: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRecoveryStatus'],
        PointInTimeRecoveryStatusEnumValueResponse.fromMap,
      ),
    );
  }
}
