// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_backups_status_enum_value.dart';
import 'point_in_time_recovery_description.dart';

/// Definition of awsDynamoDBContinuousBackupsDescription
class const AwsDynamoDBContinuousBackupsDescriptionProperties({
  /// &lt;p&gt; &lt;code&gt;ContinuousBackupsStatus&lt;/code&gt; can be one of the following states: ENABLED, DISABLED&lt;/p&gt;
  final pulumi.Input<ContinuousBackupsStatusEnumValue?>?
  continuousBackupsStatus,

  /// &lt;p&gt;The description of the point in time recovery settings applied to the table.&lt;/p&gt;
  final pulumi.Input<PointInTimeRecoveryDescription?>?
  pointInTimeRecoveryDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continuousBackupsStatus':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousBackupsStatusEnumValue,
            Map<String, dynamic>
          >(continuousBackupsStatus, (value) => value.toMap()),
      'pointInTimeRecoveryDescription':
          ?pulumi.Input.mapOptionalInputValue<
            PointInTimeRecoveryDescription,
            Map<String, dynamic>
          >(pointInTimeRecoveryDescription, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continuousBackupsStatus: pulumi.decodeOptionalObjectInput(
        map['continuousBackupsStatus'],
        ContinuousBackupsStatusEnumValue.fromMap,
      ),
      pointInTimeRecoveryDescription: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRecoveryDescription'],
        PointInTimeRecoveryDescription.fromMap,
      ),
    );
  }
}
