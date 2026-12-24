// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_site_config_auto_heal_setting_trigger_request.dart';
import 'get_windows_web_app_site_config_auto_heal_setting_trigger_slow_request.dart';
import 'get_windows_web_app_site_config_auto_heal_setting_trigger_slow_request_with_path.dart';
import 'get_windows_web_app_site_config_auto_heal_setting_trigger_status_code.dart';

class const GetWindowsWebAppSiteConfigAutoHealSettingTrigger({
  /// The amount of Private Memory used.
  required final pulumi.Input<int> privateMemoryKb,

  /// A `requests` block as defined above.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerRequest>
  >
  requests,

  /// (Optional) One or more `slowRequestWithPath` blocks as defined above.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath>
  >
  slowRequestWithPaths,

  /// A `slowRequest` block as defined above.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest>
  >
  slowRequests,

  /// A `statusCode` block as defined above.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode>
  >
  statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateMemoryKb': privateMemoryKb,
      'requests':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerRequest>,
            List<Map<String, dynamic>>
          >(
            requests,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingTriggerRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'slowRequestWithPaths':
          pulumi.Input.mapInputValue<
            List<
              GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
            >,
            List<Map<String, dynamic>>
          >(
            slowRequestWithPaths,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'slowRequests':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest>,
            List<Map<String, dynamic>>
          >(
            slowRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateMemoryKb: pulumi.decodeInput(
        map['privateMemoryKb'],
        pulumi.decodeInt,
      ),
      requests: pulumi.decodeInput(
        map['requests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingTriggerRequest.fromMap,
        ),
      ),
      slowRequestWithPaths: pulumi.decodeInput(
        map['slowRequestWithPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
              .fromMap,
        ),
      ),
      slowRequests: pulumi.decodeInput(
        map['slowRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingTriggerSlowRequest.fromMap,
        ),
      ),
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingTriggerStatusCode.fromMap,
        ),
      ),
    );
  }
}
