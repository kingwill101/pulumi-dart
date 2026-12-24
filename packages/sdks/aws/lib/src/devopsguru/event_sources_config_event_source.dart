// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_sources_config_event_source_amazon_code_guru_profiler.dart';

class const EventSourcesConfigEventSource({
  /// Stores whether DevOps Guru is configured to consume recommendations which are generated from AWS CodeGuru Profiler. See `amazonCodeGuruProfiler` below.
  required final pulumi.Input<
    List<EventSourcesConfigEventSourceAmazonCodeGuruProfiler>
  >
  amazonCodeGuruProfilers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amazonCodeGuruProfilers':
          pulumi.Input.mapInputValue<
            List<EventSourcesConfigEventSourceAmazonCodeGuruProfiler>,
            List<Map<String, dynamic>>
          >(
            amazonCodeGuruProfilers,
            (value) =>
                pulumi.Input.encodeList<
                  EventSourcesConfigEventSourceAmazonCodeGuruProfiler,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amazonCodeGuruProfilers: pulumi.decodeInput(
        map['amazonCodeGuruProfilers'],
        (value) => pulumi.decodeObjectList(
          value,
          EventSourcesConfigEventSourceAmazonCodeGuruProfiler.fromMap,
        ),
      ),
    );
  }
}
