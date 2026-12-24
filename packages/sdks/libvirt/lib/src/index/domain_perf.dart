// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_perf_event.dart';

class const DomainPerf({
  /// Specifies performance events to monitor within the domain.
  final pulumi.Input<List<DomainPerfEvent>?>? events,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'events':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainPerfEvent>,
            List<Map<String, dynamic>>
          >(
            events,
            (value) =>
                pulumi.Input.encodeList<DomainPerfEvent, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeObjectList(value, DomainPerfEvent.fromMap),
      ),
    );
  }
}
