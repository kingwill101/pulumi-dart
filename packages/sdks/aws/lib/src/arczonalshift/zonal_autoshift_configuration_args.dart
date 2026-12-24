// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zonal_autoshift_configuration_blocking_alarm.dart';
import 'zonal_autoshift_configuration_outcome_alarm.dart';

/// {@template pulumi_arczonalshift_zonal_autoshift_configuration_zonal_autoshift_configuration_args_doc}
/// The set of arguments for ZonalAutoshiftConfiguration.
/// {@endtemplate}
/// {@macro pulumi_arczonalshift_zonal_autoshift_configuration_zonal_autoshift_configuration_args_doc}
class const ZonalAutoshiftConfigurationArgs({
  /// List of time windows during which practice runs are allowed, in the format `Day:HH:MM-Day:HH:MM` (e.g., `Mon:09:00-Mon:17:00`). Cannot be used together with `blockedWindows`.
  final pulumi.Input<List<String>?>? allowedWindows,

  /// List of dates when practice runs should not be started, in the format `YYYY-MM-DD`.
  final pulumi.Input<List<String>?>? blockedDates,

  /// List of time windows during which practice runs should not be started, in the format `Day:HH:MM-Day:HH:MM` (e.g., `Mon:00:00-Mon:08:00`). Cannot be used together with `allowedWindows`.
  final pulumi.Input<List<String>?>? blockedWindows,

  /// List of CloudWatch alarms that can block practice runs when in alarm state. See `blockingAlarms` below.
  final pulumi.Input<List<ZonalAutoshiftConfigurationBlockingAlarm>?>?
  blockingAlarms,

  /// List of CloudWatch alarms monitored during practice runs. See `outcomeAlarms` below.
  final pulumi.Input<List<ZonalAutoshiftConfigurationOutcomeAlarm>?>?
  outcomeAlarms,

  /// AWS region where the resource is deployed.
  final pulumi.Input<String?>? region,

  /// The ARN of the managed resource to configure zonal autoshift for (e.g., an Application Load Balancer). Changing this creates a new resource.
  required final pulumi.Input<String> resourceArn,

  /// The status of zonal autoshift. Valid values: `ENABLED`, `DISABLED`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> zonalAutoshiftStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedWindows': ?allowedWindows,
      'blockedDates': ?blockedDates,
      'blockedWindows': ?blockedWindows,
      'blockingAlarms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZonalAutoshiftConfigurationBlockingAlarm>,
            List<Map<String, dynamic>>
          >(
            blockingAlarms,
            (value) =>
                pulumi.Input.encodeList<
                  ZonalAutoshiftConfigurationBlockingAlarm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outcomeAlarms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZonalAutoshiftConfigurationOutcomeAlarm>,
            List<Map<String, dynamic>>
          >(
            outcomeAlarms,
            (value) =>
                pulumi.Input.encodeList<
                  ZonalAutoshiftConfigurationOutcomeAlarm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'resourceArn': resourceArn,
      'zonalAutoshiftStatus': zonalAutoshiftStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedWindows: pulumi.decodeOptionalInput(
        map['allowedWindows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blockedDates: pulumi.decodeOptionalInput(
        map['blockedDates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blockedWindows: pulumi.decodeOptionalInput(
        map['blockedWindows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blockingAlarms: pulumi.decodeOptionalInput(
        map['blockingAlarms'],
        (value) => pulumi.decodeObjectList(
          value,
          ZonalAutoshiftConfigurationBlockingAlarm.fromMap,
        ),
      ),
      outcomeAlarms: pulumi.decodeOptionalInput(
        map['outcomeAlarms'],
        (value) => pulumi.decodeObjectList(
          value,
          ZonalAutoshiftConfigurationOutcomeAlarm.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      zonalAutoshiftStatus: pulumi.decodeInput(
        map['zonalAutoshiftStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
