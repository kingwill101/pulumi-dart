// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_sources_config_event_source.dart';

/// {@template pulumi_devopsguru_event_sources_config_event_sources_config_args_doc}
/// The set of arguments for EventSourcesConfig.
/// {@endtemplate}
/// {@macro pulumi_devopsguru_event_sources_config_event_sources_config_args_doc}
class const EventSourcesConfigArgs({
  /// Configuration information about the integration of DevOps Guru as the Consumer via EventBridge with another AWS Service. See `eventSources` below.
  required final pulumi.Input<List<EventSourcesConfigEventSource>> eventSources,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventSources':
          pulumi.Input.mapInputValue<
            List<EventSourcesConfigEventSource>,
            List<Map<String, dynamic>>
          >(
            eventSources,
            (value) =>
                pulumi.Input.encodeList<
                  EventSourcesConfigEventSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventSources: pulumi.decodeInput(
        map['eventSources'],
        (value) => pulumi.decodeObjectList(
          value,
          EventSourcesConfigEventSource.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
