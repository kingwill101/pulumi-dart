// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_local_resource.dart';
import 'monitor_remote_resource.dart';
import 'monitor_timeouts.dart';

/// {@template pulumi_networkflowmonitor_monitor_monitor_args_doc}
/// The set of arguments for Monitor.
/// {@endtemplate}
/// {@macro pulumi_networkflowmonitor_monitor_monitor_args_doc}
class const MonitorArgs({
  /// Local resources to monitor. A local resource in a workload is the location of the hosts where the Network Flow Monitor agent is installed.
  required final pulumi.Input<List<MonitorLocalResource>> localResources,

  /// Name of the monitor. Cannot be changed after creation.
  required final pulumi.Input<String> monitorName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Remote resources to monitor. A remote resource is the other endpoint specified for the network flow of a workload, with a local resource.
  final pulumi.Input<List<MonitorRemoteResource>?>? remoteResources,

  /// ARN of the scope for the monitor. Cannot be changed after creation.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> scopeArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<MonitorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localResources':
          pulumi.Input.mapInputValue<
            List<MonitorLocalResource>,
            List<Map<String, dynamic>>
          >(
            localResources,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorLocalResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitorName': monitorName,
      'region': ?region,
      'remoteResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitorRemoteResource>,
            List<Map<String, dynamic>>
          >(
            remoteResources,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorRemoteResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scopeArn': scopeArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localResources: pulumi.decodeInput(
        map['localResources'],
        (value) => pulumi.decodeObjectList(value, MonitorLocalResource.fromMap),
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteResources: pulumi.decodeOptionalInput(
        map['remoteResources'],
        (value) =>
            pulumi.decodeObjectList(value, MonitorRemoteResource.fromMap),
      ),
      scopeArn: pulumi.decodeInput(map['scopeArn'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MonitorTimeouts.fromMap,
      ),
    );
  }
}
