// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trigger_action_notification_property.dart';

class const TriggerAction({
  /// Arguments to be passed to the job. You can specify arguments here that your own job-execution script consumes, as well as arguments that AWS Glue itself consumes.
  final pulumi.Input<Map<String, String>?>? arguments,

  /// Name of the crawler to be executed. Conflicts with `jobName`.
  final pulumi.Input<String?>? crawlerName,

  /// Name of a job to be executed. Conflicts with `crawlerName`.
  final pulumi.Input<String?>? jobName,

  /// Configuration properties of a job run notification. See `notificationProperty` details below.
  final pulumi.Input<TriggerActionNotificationProperty?>? notificationProperty,

  /// Name of the Security Configuration structure to be used with this action.
  final pulumi.Input<String?>? securityConfiguration,

  /// Job run timeout in minutes. It overrides the timeout value of the job.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'crawlerName': ?crawlerName,
      'jobName': ?jobName,
      'notificationProperty':
          ?pulumi.Input.mapOptionalInputValue<
            TriggerActionNotificationProperty,
            Map<String, dynamic>
          >(notificationProperty, (value) => value.toMap()),
      'securityConfiguration': ?securityConfiguration,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      crawlerName: pulumi.decodeOptionalInput(
        map['crawlerName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      notificationProperty: pulumi.decodeOptionalObjectInput(
        map['notificationProperty'],
        TriggerActionNotificationProperty.fromMap,
      ),
      securityConfiguration: pulumi.decodeOptionalInput(
        map['securityConfiguration'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}
