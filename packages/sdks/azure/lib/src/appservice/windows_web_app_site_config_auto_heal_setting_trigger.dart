// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_site_config_auto_heal_setting_trigger_requests.dart';
import 'windows_web_app_site_config_auto_heal_setting_trigger_slow_request.dart';
import 'windows_web_app_site_config_auto_heal_setting_trigger_slow_request_with_path.dart';
import 'windows_web_app_site_config_auto_heal_setting_trigger_status_code.dart';

class const WindowsWebAppSiteConfigAutoHealSettingTrigger({
  /// The amount of Private Memory to be consumed for this rule to trigger. Possible values are between `102400` and `13631488`.
  final pulumi.Input<int?>? privateMemoryKb,

  /// A `requests` block as defined above.
  final pulumi.Input<WindowsWebAppSiteConfigAutoHealSettingTriggerRequests?>?
  requests,

  /// A `slowRequest` block as defined above.
  final pulumi.Input<WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest?>?
  slowRequest,

  /// One or more `slowRequestWithPath` blocks as defined above.
  final pulumi.Input<
    List<WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath>?
  >?
  slowRequestWithPaths,

  /// One or more `statusCode` blocks as defined above.
  final pulumi.Input<
    List<WindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode>?
  >?
  statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateMemoryKb': ?privateMemoryKb,
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSiteConfigAutoHealSettingTriggerRequests,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'slowRequest':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest,
            Map<String, dynamic>
          >(slowRequest, (value) => value.toMap()),
      'slowRequestWithPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
            >,
            List<Map<String, dynamic>>
          >(
            slowRequestWithPaths,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateMemoryKb: pulumi.decodeOptionalInput(
        map['privateMemoryKb'],
        pulumi.decodeInt,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        WindowsWebAppSiteConfigAutoHealSettingTriggerRequests.fromMap,
      ),
      slowRequest: pulumi.decodeOptionalObjectInput(
        map['slowRequest'],
        WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest.fromMap,
      ),
      slowRequestWithPaths: pulumi.decodeOptionalInput(
        map['slowRequestWithPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
              .fromMap,
        ),
      ),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode.fromMap,
        ),
      ),
    );
  }
}
