// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_container_startup_probe_header.dart';

class const JobTemplateContainerStartupProbe({
  /// The number of consecutive failures required to consider this probe as failed. Possible values are between `1` and `240`. Defaults to `3`.
  final pulumi.Input<int?>? failureCountThreshold,

  /// A `header` block as detailed below.
  final pulumi.Input<List<JobTemplateContainerStartupProbeHeader>?>? headers,

  /// The value for the host header which should be sent with this probe. If unspecified, the IP Address of the Pod is used as the host header. Setting a value for `Host` in `headers` can be used to override this for `HTTP` and `HTTPS` type probes.
  final pulumi.Input<String?>? host,

  /// The number of seconds elapsed after the container has started before the probe is initiated. Possible values are between `0` and `60`. Defaults to `0` seconds.
  final pulumi.Input<int?>? initialDelay,

  /// How often, in seconds, the probe should run. Possible values are between `1` and `240`. Defaults to `10`
  final pulumi.Input<int?>? intervalSeconds,

  /// The URI to use with the `host` for http type probes. Not valid for `TCP` type probes. Defaults to `/`.
  final pulumi.Input<String?>? path,

  /// The port number on which to connect. Possible values are between `1` and `65535`.
  required final pulumi.Input<int> port,

  /// The time in seconds after the container is sent the termination signal before the process if forcibly killed.
  final pulumi.Input<int?>? terminationGracePeriodSeconds,

  /// Time in seconds after which the probe times out. Possible values are in the range `1` - `240`. Defaults to `1`.
  final pulumi.Input<int?>? timeout,

  /// Type of probe. Possible values are `TCP`, `HTTP`, and `HTTPS`.
  required final pulumi.Input<String> transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureCountThreshold': ?failureCountThreshold,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateContainerStartupProbeHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateContainerStartupProbeHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'host': ?host,
      'initialDelay': ?initialDelay,
      'intervalSeconds': ?intervalSeconds,
      'path': ?path,
      'port': port,
      'terminationGracePeriodSeconds': ?terminationGracePeriodSeconds,
      'timeout': ?timeout,
      'transport': transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureCountThreshold: pulumi.decodeOptionalInput(
        map['failureCountThreshold'],
        pulumi.decodeInt,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateContainerStartupProbeHeader.fromMap,
        ),
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      initialDelay: pulumi.decodeOptionalInput(
        map['initialDelay'],
        pulumi.decodeInt,
      ),
      intervalSeconds: pulumi.decodeOptionalInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      terminationGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['terminationGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      transport: pulumi.decodeInput(map['transport'], pulumi.decodeString),
    );
  }
}
