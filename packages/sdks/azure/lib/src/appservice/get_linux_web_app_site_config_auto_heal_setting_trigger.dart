// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_site_config_auto_heal_setting_trigger_request.dart';
import 'get_linux_web_app_site_config_auto_heal_setting_trigger_slow_request.dart';
import 'get_linux_web_app_site_config_auto_heal_setting_trigger_slow_request_with_path.dart';
import 'get_linux_web_app_site_config_auto_heal_setting_trigger_status_code.dart';

class const GetLinuxWebAppSiteConfigAutoHealSettingTrigger({
  /// A `requests` block as defined above.
  required final pulumi.Input<
    List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerRequest>
  >
  requests,

  /// (Optional) One or more `slowRequestWithPath` blocks as defined above.
  required final pulumi.Input<
    List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath>
  >
  slowRequestWithPaths,

  /// A `slowRequest` block as defined above.
  final pulumi.Input<
    List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest>?
  >?
  slowRequests,

  /// A `statusCode` block as defined above.
  required final pulumi.Input<
    List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode>
  >
  statusCodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requests':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerRequest>,
            List<Map<String, dynamic>>
          >(
            requests,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSettingTriggerRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'slowRequestWithPaths':
          pulumi.Input.mapInputValue<
            List<
              GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
            >,
            List<Map<String, dynamic>>
          >(
            slowRequestWithPaths,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'slowRequests':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest>,
            List<Map<String, dynamic>>
          >(
            slowRequests,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requests: pulumi.decodeInput(
        map['requests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigAutoHealSettingTriggerRequest.fromMap,
        ),
      ),
      slowRequestWithPaths: pulumi.decodeInput(
        map['slowRequestWithPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequestWithPath
              .fromMap,
        ),
      ),
      slowRequests: pulumi.decodeOptionalInput(
        map['slowRequests'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigAutoHealSettingTriggerSlowRequest.fromMap,
        ),
      ),
      statusCodes: pulumi.decodeInput(
        map['statusCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigAutoHealSettingTriggerStatusCode.fromMap,
        ),
      ),
    );
  }
}
