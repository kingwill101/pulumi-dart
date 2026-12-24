// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_site_config_auto_heal_setting_trigger_requests.dart';
import 'linux_web_app_site_config_auto_heal_setting_trigger_slow_request.dart';
import 'linux_web_app_site_config_auto_heal_setting_trigger_slow_request_with_path.dart';
import 'linux_web_app_site_config_auto_heal_setting_trigger_status_code.dart';

class const LinuxWebAppSiteConfigAutoHealSettingTrigger({
  /// A `requests` block as defined above.
  final pulumi.Input<LinuxWebAppSiteConfigAutoHealSettingTriggerRequests?>?
  requests,

  /// A `slowRequest` blocks as defined above.
  final pulumi.Input<LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest?>?
  slowRequest,

  /// One or more `slowRequestWithPath` blocks as defined above.
  final pulumi.Input<
    List<LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath>?
  >?
  slowRequestWithPaths,

  /// One or more `statusCode` blocks as defined above.
  final pulumi.Input<
    List<LinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode>?
  >?
  statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSiteConfigAutoHealSettingTriggerRequests,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'slowRequest':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest,
            Map<String, dynamic>
          >(slowRequest, (value) => value.toMap()),
      'slowRequestWithPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
            >,
            List<Map<String, dynamic>>
          >(
            slowRequestWithPaths,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        LinuxWebAppSiteConfigAutoHealSettingTriggerRequests.fromMap,
      ),
      slowRequest: pulumi.decodeOptionalObjectInput(
        map['slowRequest'],
        LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest.fromMap,
      ),
      slowRequestWithPaths: pulumi.decodeOptionalInput(
        map['slowRequestWithPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
              .fromMap,
        ),
      ),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode.fromMap,
        ),
      ),
    );
  }
}
