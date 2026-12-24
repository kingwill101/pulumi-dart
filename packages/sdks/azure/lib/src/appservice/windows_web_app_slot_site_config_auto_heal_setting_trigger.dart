// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_site_config_auto_heal_setting_trigger_requests.dart';
import 'windows_web_app_slot_site_config_auto_heal_setting_trigger_slow_request.dart';
import 'windows_web_app_slot_site_config_auto_heal_setting_trigger_slow_request_with_path.dart';
import 'windows_web_app_slot_site_config_auto_heal_setting_trigger_status_code.dart';

class const WindowsWebAppSlotSiteConfigAutoHealSettingTrigger({
  /// The amount of Private Memory to be consumed for this rule to trigger. Possible values are between `102400` and `13631488`.
  final pulumi.Input<int?>? privateMemoryKb,

  /// A `requests` block as defined above.
  final pulumi.Input<
    WindowsWebAppSlotSiteConfigAutoHealSettingTriggerRequests?
  >?
  requests,

  /// A `slowRequest` block as defined above.
  final pulumi.Input<
    WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequest?
  >?
  slowRequest,

  /// One or more `slowRequestWithPath` blocks as defined above.
  final pulumi.Input<
    List<WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath>?
  >?
  slowRequestWithPaths,

  /// One or more `statusCode` blocks as defined above.
  final pulumi.Input<
    List<WindowsWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode>?
  >?
  statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateMemoryKb': ?privateMemoryKb,
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotSiteConfigAutoHealSettingTriggerRequests,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'slowRequest':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequest,
            Map<String, dynamic>
          >(slowRequest, (value) => value.toMap()),
      'slowRequestWithPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath
            >,
            List<Map<String, dynamic>>
          >(
            slowRequestWithPaths,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode,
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
        WindowsWebAppSlotSiteConfigAutoHealSettingTriggerRequests.fromMap,
      ),
      slowRequest: pulumi.decodeOptionalObjectInput(
        map['slowRequest'],
        WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequest.fromMap,
      ),
      slowRequestWithPaths: pulumi.decodeOptionalInput(
        map['slowRequestWithPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSlotSiteConfigAutoHealSettingTriggerSlowRequestWithPath
              .fromMap,
        ),
      ),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSlotSiteConfigAutoHealSettingTriggerStatusCode.fromMap,
        ),
      ),
    );
  }
}
