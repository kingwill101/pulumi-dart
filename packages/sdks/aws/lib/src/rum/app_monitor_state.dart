// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_monitor_app_monitor_configuration.dart';
import 'app_monitor_custom_events.dart';

/// Input properties used for looking up and filtering AppMonitor resources.
class const AppMonitorState({
  /// configuration data for the app monitor. See appMonitorConfiguration below.
  final pulumi.Input<AppMonitorAppMonitorConfiguration?>?
  appMonitorConfiguration,

  /// The unique ID of the app monitor. Useful for JS templates.
  final pulumi.Input<String?>? appMonitorId,

  /// ARN specifying the app monitor.
  final pulumi.Input<String?>? arn,

  /// Specifies whether this app monitor allows the web client to define and send custom events. If you omit this parameter, custom events are `DISABLED`. See customEvents below.
  final pulumi.Input<AppMonitorCustomEvents?>? customEvents,

  /// Data collected by RUM is kept by RUM for 30 days and then deleted. This parameter specifies whether RUM sends a copy of this telemetry data to Amazon CloudWatch Logs in your account. This enables you to keep the telemetry data for more than 30 days, but it does incur Amazon CloudWatch Logs charges. Default value is `false`.
  final pulumi.Input<bool?>? cwLogEnabled,

  /// The name of the log group where the copies are stored.
  final pulumi.Input<String?>? cwLogGroup,

  /// The top-level internet domain name for which your application has administrative authority. Exactly one of `domain` or `domainList` must be specified.
  final pulumi.Input<String?>? domain,

  /// A list of internet domain names for which your application has administrative authority. Exactly one of `domain` or `domainList` must be specified.
  final pulumi.Input<List<String>?>? domainLists,

  /// The name of the log stream.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appMonitorConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AppMonitorAppMonitorConfiguration,
            Map<String, dynamic>
          >(appMonitorConfiguration, (value) => value.toMap()),
      'appMonitorId': ?appMonitorId,
      'arn': ?arn,
      'customEvents':
          ?pulumi.Input.mapOptionalInputValue<
            AppMonitorCustomEvents,
            Map<String, dynamic>
          >(customEvents, (value) => value.toMap()),
      'cwLogEnabled': ?cwLogEnabled,
      'cwLogGroup': ?cwLogGroup,
      'domain': ?domain,
      'domainLists': ?domainLists,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appMonitorConfiguration: pulumi.decodeOptionalObjectInput(
        map['appMonitorConfiguration'],
        AppMonitorAppMonitorConfiguration.fromMap,
      ),
      appMonitorId: pulumi.decodeOptionalInput(
        map['appMonitorId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      customEvents: pulumi.decodeOptionalObjectInput(
        map['customEvents'],
        AppMonitorCustomEvents.fromMap,
      ),
      cwLogEnabled: pulumi.decodeOptionalInput(
        map['cwLogEnabled'],
        pulumi.decodeBool,
      ),
      cwLogGroup: pulumi.decodeOptionalInput(
        map['cwLogGroup'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      domainLists: pulumi.decodeOptionalInput(
        map['domainLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
