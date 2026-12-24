// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_local_resource.dart';
import 'monitor_remote_resource.dart';
import 'monitor_timeouts.dart';

/// Input properties used for looking up and filtering Monitor resources.
class const MonitorState({
  /// Local resources to monitor. A local resource in a workload is the location of the hosts where the Network Flow Monitor agent is installed.
  final pulumi.Input<List<MonitorLocalResource>?>? localResources,

  /// ARN of the monitor.
  final pulumi.Input<String?>? monitorArn,

  /// Name of the monitor. Cannot be changed after creation.
  final pulumi.Input<String?>? monitorName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Remote resources to monitor. A remote resource is the other endpoint specified for the network flow of a workload, with a local resource.
  final pulumi.Input<List<MonitorRemoteResource>?>? remoteResources,

  /// ARN of the scope for the monitor. Cannot be changed after creation.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? scopeArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<MonitorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'localResources':
          ?pulumi.Input.mapOptionalInputValue<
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
      'monitorArn': ?monitorArn,
      'monitorName': ?monitorName,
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
      'scopeArn': ?scopeArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            MonitorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      localResources: pulumi.decodeOptionalInput(
        map['localResources'],
        (value) => pulumi.decodeObjectList(value, MonitorLocalResource.fromMap),
      ),
      monitorArn: pulumi.decodeOptionalInput(
        map['monitorArn'],
        pulumi.decodeString,
      ),
      monitorName: pulumi.decodeOptionalInput(
        map['monitorName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteResources: pulumi.decodeOptionalInput(
        map['remoteResources'],
        (value) =>
            pulumi.decodeObjectList(value, MonitorRemoteResource.fromMap),
      ),
      scopeArn: pulumi.decodeOptionalInput(
        map['scopeArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        MonitorTimeouts.fromMap,
      ),
    );
  }
}
