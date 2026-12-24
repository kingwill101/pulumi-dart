// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'allowlist_custom_alert_rule.dart';
import 'denylist_custom_alert_rule.dart';
import 'threshold_custom_alert_rule.dart';
import 'time_window_custom_alert_rule.dart';

/// {@template pulumi_security_device_security_group_args_doc}
/// The set of arguments for DeviceSecurityGroup.
/// {@endtemplate}
/// {@macro pulumi_security_device_security_group_args_doc}
class const DeviceSecurityGroupArgs({
  /// The allow-list custom alert rules.
  final pulumi.Input<List<AllowlistCustomAlertRule>?>? allowlistRules,

  /// The deny-list custom alert rules.
  final pulumi.Input<List<DenylistCustomAlertRule>?>? denylistRules,

  /// The name of the device security group. Note that the name of the device security group is case insensitive.
  final pulumi.Input<String?>? deviceSecurityGroupName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// The list of custom alert threshold rules.
  final pulumi.Input<List<ThresholdCustomAlertRule>?>? thresholdRules,

  /// The list of custom alert time-window rules.
  final pulumi.Input<List<TimeWindowCustomAlertRule>?>? timeWindowRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlistRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AllowlistCustomAlertRule>,
            List<Map<String, dynamic>>
          >(
            allowlistRules,
            (value) =>
                pulumi.Input.encodeList<
                  AllowlistCustomAlertRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'denylistRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<DenylistCustomAlertRule>,
            List<Map<String, dynamic>>
          >(
            denylistRules,
            (value) =>
                pulumi.Input.encodeList<
                  DenylistCustomAlertRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deviceSecurityGroupName': ?deviceSecurityGroupName,
      'resourceId': resourceId,
      'thresholdRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThresholdCustomAlertRule>,
            List<Map<String, dynamic>>
          >(
            thresholdRules,
            (value) =>
                pulumi.Input.encodeList<
                  ThresholdCustomAlertRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeWindowRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<TimeWindowCustomAlertRule>,
            List<Map<String, dynamic>>
          >(
            timeWindowRules,
            (value) =>
                pulumi.Input.encodeList<
                  TimeWindowCustomAlertRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlistRules: pulumi.decodeOptionalInput(
        map['allowlistRules'],
        (value) =>
            pulumi.decodeObjectList(value, AllowlistCustomAlertRule.fromMap),
      ),
      denylistRules: pulumi.decodeOptionalInput(
        map['denylistRules'],
        (value) =>
            pulumi.decodeObjectList(value, DenylistCustomAlertRule.fromMap),
      ),
      deviceSecurityGroupName: pulumi.decodeOptionalInput(
        map['deviceSecurityGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      thresholdRules: pulumi.decodeOptionalInput(
        map['thresholdRules'],
        (value) =>
            pulumi.decodeObjectList(value, ThresholdCustomAlertRule.fromMap),
      ),
      timeWindowRules: pulumi.decodeOptionalInput(
        map['timeWindowRules'],
        (value) =>
            pulumi.decodeObjectList(value, TimeWindowCustomAlertRule.fromMap),
      ),
    );
  }
}
