// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_container_readiness_probe_header.dart';

class const GetAppTemplateContainerReadinessProbe({
  /// The number of consecutive failures required to consider this probe as failed.
  required final pulumi.Input<int> failureCountThreshold,

  /// A `header` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainerReadinessProbeHeader>>
  headers,

  /// The value for the host header which should be sent with this probe.
  required final pulumi.Input<String> host,

  /// The number of seconds elapsed after the container has started before the probe is initiated.
  required final pulumi.Input<int> initialDelay,

  /// How often, in seconds, the probe should run.
  required final pulumi.Input<int> intervalSeconds,

  /// The path in the container at which to mount this volume.
  required final pulumi.Input<String> path,

  /// The port number on which to connect.
  required final pulumi.Input<int> port,

  /// The number of consecutive successful responses required to consider this probe as successful.
  required final pulumi.Input<int> successCountThreshold,

  /// Time in seconds after which the probe times out.
  required final pulumi.Input<int> timeout,

  /// The transport method for the Ingress.
  required final pulumi.Input<String> transport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureCountThreshold': failureCountThreshold,
      'headers':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainerReadinessProbeHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainerReadinessProbeHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'host': host,
      'initialDelay': initialDelay,
      'intervalSeconds': intervalSeconds,
      'path': path,
      'port': port,
      'successCountThreshold': successCountThreshold,
      'timeout': timeout,
      'transport': transport,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failureCountThreshold: pulumi.decodeInput(
        map['failureCountThreshold'],
        pulumi.decodeInt,
      ),
      headers: pulumi.decodeInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateContainerReadinessProbeHeader.fromMap,
        ),
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      initialDelay: pulumi.decodeInput(map['initialDelay'], pulumi.decodeInt),
      intervalSeconds: pulumi.decodeInput(
        map['intervalSeconds'],
        pulumi.decodeInt,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      successCountThreshold: pulumi.decodeInput(
        map['successCountThreshold'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      transport: pulumi.decodeInput(map['transport'], pulumi.decodeString),
    );
  }
}
