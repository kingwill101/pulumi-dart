// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_slot_site_config_auto_heal_setting_trigger_requests.dart';
import 'linux_web_app_slot_site_config_auto_heal_setting_trigger_slow_request.dart';
import 'linux_web_app_slot_site_config_auto_heal_setting_trigger_slow_request_with_path.dart';
import 'linux_web_app_slot_site_config_auto_heal_setting_trigger_status_code.dart';

class const LinuxWebAppSlotSiteConfigAutoHealSettingTrigger({
  /// A `requests` block as defined above.
  final pulumi.Input<LinuxWebAppSlotSiteConfigAutoHealSettingTriggerRequests?>?
  requests,

  /// A `slowRequest` block as defined above.
  final pulumi.Input<
    LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequest?
  >?
  slowRequest,

  /// One or more `slowRequestWithPath` blocks as defined above.
  final pulumi.Input<
    List<LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath>?
  >?
  slowRequestWithPaths,

  /// One or more `statusCode` blocks as defined above.
  final pulumi.Input<
    List<LinuxWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode>?
  >?
  statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotSiteConfigAutoHealSettingTriggerRequests,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'slowRequest':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequest,
            Map<String, dynamic>
          >(slowRequest, (value) => value.toMap()),
      'slowRequestWithPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath
            >,
            List<Map<String, dynamic>>
          >(
            slowRequestWithPaths,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        LinuxWebAppSlotSiteConfigAutoHealSettingTriggerRequests.fromMap,
      ),
      slowRequest: pulumi.decodeOptionalObjectInput(
        map['slowRequest'],
        LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequest.fromMap,
      ),
      slowRequestWithPaths: pulumi.decodeOptionalInput(
        map['slowRequestWithPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath
              .fromMap,
        ),
      ),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode.fromMap,
        ),
      ),
    );
  }
}
