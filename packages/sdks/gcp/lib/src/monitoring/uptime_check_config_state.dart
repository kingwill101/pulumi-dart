// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'uptime_check_config_content_matcher.dart';
import 'uptime_check_config_http_check.dart';
import 'uptime_check_config_monitored_resource.dart';
import 'uptime_check_config_resource_group.dart';
import 'uptime_check_config_synthetic_monitor.dart';
import 'uptime_check_config_tcp_check.dart';

/// Input properties used for looking up and filtering UptimeCheckConfig resources.
class const UptimeCheckConfigState({
  /// The checker type to use for the check. If the monitored resource type is `servicedirectoryService`, `checkerType` must be set to `VPC_CHECKERS`.
  /// Possible values are: `STATIC_IP_CHECKERS`, `VPC_CHECKERS`.
  final pulumi.Input<String?>? checkerType,

  /// The expected content on the page the check is run against. Currently, only the first entry in the list is supported, and other entries will be ignored. The server will look for an exact match of the string in the page response's content. This field is optional and should only be specified if a content match is required.
  /// Structure is documented below.
  final pulumi.Input<List<UptimeCheckConfigContentMatcher>?>? contentMatchers,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A human-friendly name for the uptime check configuration. The display name should be unique within a Stackdriver Workspace in order to make it easier to identify; however, uniqueness is not enforced.
  final pulumi.Input<String?>? displayName,

  /// Contains information needed to make an HTTP or HTTPS check.
  /// Structure is documented below.
  final pulumi.Input<UptimeCheckConfigHttpCheck?>? httpCheck,

  /// Specifies whether to log the results of failed probes to Cloud Logging.
  final pulumi.Input<bool?>? logCheckFailures,

  /// The [monitored resource](https://cloud.google.com/monitoring/api/resources) associated with the
  /// configuration. The following monitored resource types are supported for
  /// uptime checks:
  final pulumi.Input<UptimeCheckConfigMonitoredResource?>? monitoredResource,

  /// A unique resource name for this UptimeCheckConfig. The format is `projects/[PROJECT_ID]/uptimeCheckConfigs/[UPTIME_CHECK_ID]`.
  final pulumi.Input<String?>? name,

  /// How often, in seconds, the uptime check is performed. Currently, the only supported values are 60s (1 minute), 300s (5 minutes), 600s (10 minutes), and 900s (15 minutes). Optional, defaults to 300s.
  final pulumi.Input<String?>? period,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The group resource associated with the configuration.
  /// Structure is documented below.
  final pulumi.Input<UptimeCheckConfigResourceGroup?>? resourceGroup,

  /// The list of regions from which the check will be run. Some regions contain one location, and others contain more than one. If this field is specified, enough regions to include a minimum of 3 locations must be provided, or an error message is returned. Not specifying this field will result in uptime checks running from all regions.
  final pulumi.Input<List<String>?>? selectedRegions,

  /// A Synthetic Monitor deployed to a Cloud Functions V2 instance.
  /// Structure is documented below.
  final pulumi.Input<UptimeCheckConfigSyntheticMonitor?>? syntheticMonitor,

  /// Contains information needed to make a TCP check.
  /// Structure is documented below.
  final pulumi.Input<UptimeCheckConfigTcpCheck?>? tcpCheck,

  /// The maximum amount of time to wait for the request to complete (must be between 1 and 60 seconds). See the accepted formats
  final pulumi.Input<String?>? timeout,

  /// The id of the uptime check
  final pulumi.Input<String?>? uptimeCheckId,

  /// User-supplied key/value data to be used for organizing and identifying the `UptimeCheckConfig` objects. The field can contain up to 64 entries. Each key and value is limited to 63 Unicode characters or 128 bytes, whichever is smaller. Labels and values can contain only lowercase letters, numerals, underscores, and dashes. Keys must begin with a letter.
  final pulumi.Input<Map<String, String>?>? userLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'checkerType': ?checkerType,
      'contentMatchers':
          ?pulumi.Input.mapOptionalInputValue<
            List<UptimeCheckConfigContentMatcher>,
            List<Map<String, dynamic>>
          >(
            contentMatchers,
            (value) =>
                pulumi.Input.encodeList<
                  UptimeCheckConfigContentMatcher,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'httpCheck':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigHttpCheck,
            Map<String, dynamic>
          >(httpCheck, (value) => value.toMap()),
      'logCheckFailures': ?logCheckFailures,
      'monitoredResource':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigMonitoredResource,
            Map<String, dynamic>
          >(monitoredResource, (value) => value.toMap()),
      'name': ?name,
      'period': ?period,
      'project': ?project,
      'resourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigResourceGroup,
            Map<String, dynamic>
          >(resourceGroup, (value) => value.toMap()),
      'selectedRegions': ?selectedRegions,
      'syntheticMonitor':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigSyntheticMonitor,
            Map<String, dynamic>
          >(syntheticMonitor, (value) => value.toMap()),
      'tcpCheck':
          ?pulumi.Input.mapOptionalInputValue<
            UptimeCheckConfigTcpCheck,
            Map<String, dynamic>
          >(tcpCheck, (value) => value.toMap()),
      'timeout': ?timeout,
      'uptimeCheckId': ?uptimeCheckId,
      'userLabels': ?userLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checkerType: pulumi.decodeOptionalInput(
        map['checkerType'],
        pulumi.decodeString,
      ),
      contentMatchers: pulumi.decodeOptionalInput(
        map['contentMatchers'],
        (value) => pulumi.decodeObjectList(
          value,
          UptimeCheckConfigContentMatcher.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      httpCheck: pulumi.decodeOptionalObjectInput(
        map['httpCheck'],
        UptimeCheckConfigHttpCheck.fromMap,
      ),
      logCheckFailures: pulumi.decodeOptionalInput(
        map['logCheckFailures'],
        pulumi.decodeBool,
      ),
      monitoredResource: pulumi.decodeOptionalObjectInput(
        map['monitoredResource'],
        UptimeCheckConfigMonitoredResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      resourceGroup: pulumi.decodeOptionalObjectInput(
        map['resourceGroup'],
        UptimeCheckConfigResourceGroup.fromMap,
      ),
      selectedRegions: pulumi.decodeOptionalInput(
        map['selectedRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      syntheticMonitor: pulumi.decodeOptionalObjectInput(
        map['syntheticMonitor'],
        UptimeCheckConfigSyntheticMonitor.fromMap,
      ),
      tcpCheck: pulumi.decodeOptionalObjectInput(
        map['tcpCheck'],
        UptimeCheckConfigTcpCheck.fromMap,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
      uptimeCheckId: pulumi.decodeOptionalInput(
        map['uptimeCheckId'],
        pulumi.decodeString,
      ),
      userLabels: pulumi.decodeOptionalInput(
        map['userLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
