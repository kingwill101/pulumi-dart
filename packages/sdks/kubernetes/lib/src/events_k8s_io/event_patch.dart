// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/event_source_patch.dart';
import '../core/object_reference_patch.dart';
import '../meta/object_meta_patch.dart';
import 'event_series_patch.dart';

/// Event is a report of an event somewhere in the cluster. It generally denotes some state change in the system. Events have a limited retention time and triggers and messages may evolve with time.  Event consumers should not rely on the timing of an event with a given Reason reflecting a consistent underlying trigger, or the continued existence of events with that Reason.  Events should be treated as informative, best-effort, supplemental data.
class const EventPatch({
  /// action is what action was taken/failed regarding to the regarding object. It is machine-readable. This field cannot be empty for new Events and it can have at most 128 characters.
  final pulumi.Input<String?>? action,

  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// deprecatedCount is the deprecated field assuring backward compatibility with core.v1 Event type.
  final pulumi.Input<int?>? deprecatedCount,

  /// deprecatedFirstTimestamp is the deprecated field assuring backward compatibility with core.v1 Event type.
  final pulumi.Input<String?>? deprecatedFirstTimestamp,

  /// deprecatedLastTimestamp is the deprecated field assuring backward compatibility with core.v1 Event type.
  final pulumi.Input<String?>? deprecatedLastTimestamp,

  /// deprecatedSource is the deprecated field assuring backward compatibility with core.v1 Event type.
  final pulumi.Input<EventSourcePatch?>? deprecatedSource,

  /// eventTime is the time when this Event was first observed. It is required.
  final pulumi.Input<String?>? eventTime,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,

  /// metadata is the standard object's metadata. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#metadata
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// note is a human-readable description of the status of this operation. Maximal length of the note is 1kB, but libraries should be prepared to handle values up to 64kB.
  final pulumi.Input<String?>? note,

  /// reason is why the action was taken. It is human-readable. This field cannot be empty for new Events and it can have at most 128 characters.
  final pulumi.Input<String?>? reason,

  /// regarding contains the object this Event is about. In most cases it's an Object reporting controller implements, e.g. ReplicaSetController implements ReplicaSets and this event is emitted because it acts on some changes in a ReplicaSet object.
  final pulumi.Input<ObjectReferencePatch?>? regarding,

  /// related is the optional secondary object for more complex actions. E.g. when regarding object triggers a creation or deletion of related object.
  final pulumi.Input<ObjectReferencePatch?>? related,

  /// reportingController is the name of the controller that emitted this Event, e.g. `kubernetes.io/kubelet`. This field cannot be empty for new Events.
  final pulumi.Input<String?>? reportingController,

  /// reportingInstance is the ID of the controller instance, e.g. `kubelet-xyzf`. This field cannot be empty for new Events and it can have at most 128 characters.
  final pulumi.Input<String?>? reportingInstance,

  /// series is data about the Event series this event represents or nil if it's a singleton Event.
  final pulumi.Input<EventSeriesPatch?>? series,

  /// type is the type of this event (Normal, Warning), new types could be added in the future. It is machine-readable. This field cannot be empty for new Events.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'apiVersion': ?apiVersion,
      'deprecatedCount': ?deprecatedCount,
      'deprecatedFirstTimestamp': ?deprecatedFirstTimestamp,
      'deprecatedLastTimestamp': ?deprecatedLastTimestamp,
      'deprecatedSource':
          ?pulumi.Input.mapOptionalInputValue<
            EventSourcePatch,
            Map<String, dynamic>
          >(deprecatedSource, (value) => value.toMap()),
      'eventTime': ?eventTime,
      'kind': ?kind,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectMetaPatch,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'note': ?note,
      'reason': ?reason,
      'regarding':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReferencePatch,
            Map<String, dynamic>
          >(regarding, (value) => value.toMap()),
      'related':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectReferencePatch,
            Map<String, dynamic>
          >(related, (value) => value.toMap()),
      'reportingController': ?reportingController,
      'reportingInstance': ?reportingInstance,
      'series':
          ?pulumi.Input.mapOptionalInputValue<
            EventSeriesPatch,
            Map<String, dynamic>
          >(series, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      apiVersion: pulumi.decodeOptionalInput(
        map['apiVersion'],
        pulumi.decodeString,
      ),
      deprecatedCount: pulumi.decodeOptionalInput(
        map['deprecatedCount'],
        pulumi.decodeInt,
      ),
      deprecatedFirstTimestamp: pulumi.decodeOptionalInput(
        map['deprecatedFirstTimestamp'],
        pulumi.decodeString,
      ),
      deprecatedLastTimestamp: pulumi.decodeOptionalInput(
        map['deprecatedLastTimestamp'],
        pulumi.decodeString,
      ),
      deprecatedSource: pulumi.decodeOptionalObjectInput(
        map['deprecatedSource'],
        EventSourcePatch.fromMap,
      ),
      eventTime: pulumi.decodeOptionalInput(
        map['eventTime'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        ObjectMetaPatch.fromMap,
      ),
      note: pulumi.decodeOptionalInput(map['note'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      regarding: pulumi.decodeOptionalObjectInput(
        map['regarding'],
        ObjectReferencePatch.fromMap,
      ),
      related: pulumi.decodeOptionalObjectInput(
        map['related'],
        ObjectReferencePatch.fromMap,
      ),
      reportingController: pulumi.decodeOptionalInput(
        map['reportingController'],
        pulumi.decodeString,
      ),
      reportingInstance: pulumi.decodeOptionalInput(
        map['reportingInstance'],
        pulumi.decodeString,
      ),
      series: pulumi.decodeOptionalObjectInput(
        map['series'],
        EventSeriesPatch.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
