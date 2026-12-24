// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/event_source_patch.dart';
import '../core/object_reference_patch.dart';
import '../meta/object_meta_patch.dart';
import 'event_series_patch_events_k8s_io_v1beta1.dart';

/// {@template pulumi_events_k8s_io_v1beta1_event_patch_events_k8s_io_v1beta1_args_doc}
/// The set of arguments for EventPatch.
/// {@endtemplate}
/// {@macro pulumi_events_k8s_io_v1beta1_event_patch_events_k8s_io_v1beta1_args_doc}
class const EventPatchEventsK8sIoV1beta1Args({
  /// What action was taken/failed regarding to the regarding object.
  final pulumi.Input<String?>? action,

  /// APIVersion defines the versioned schema of this representation of an object. Servers should convert recognized schemas to the latest internal value, and may reject unrecognized values. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources
  final pulumi.Input<String?>? apiVersion,

  /// Deprecated field assuring backward compatibility with core.v1 Event type
  final pulumi.Input<int?>? deprecatedCount,

  /// Deprecated field assuring backward compatibility with core.v1 Event type
  final pulumi.Input<String?>? deprecatedFirstTimestamp,

  /// Deprecated field assuring backward compatibility with core.v1 Event type
  final pulumi.Input<String?>? deprecatedLastTimestamp,

  /// Deprecated field assuring backward compatibility with core.v1 Event type
  final pulumi.Input<EventSourcePatch?>? deprecatedSource,

  /// Required. Time when this Event was first observed.
  final pulumi.Input<String?>? eventTime,

  /// Kind is a string value representing the REST resource this object represents. Servers may infer this from the endpoint the client submits requests to. Cannot be updated. In CamelCase. More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
  final pulumi.Input<String?>? kind,
  final pulumi.Input<ObjectMetaPatch?>? metadata,

  /// Optional. A human-readable description of the status of this operation. Maximal length of the note is 1kB, but libraries should be prepared to handle values up to 64kB.
  final pulumi.Input<String?>? note,

  /// Why the action was taken.
  final pulumi.Input<String?>? reason,

  /// The object this Event is about. In most cases it's an Object reporting controller implements. E.g. ReplicaSetController implements ReplicaSets and this event is emitted because it acts on some changes in a ReplicaSet object.
  final pulumi.Input<ObjectReferencePatch?>? regarding,

  /// Optional secondary object for more complex actions. E.g. when regarding object triggers a creation or deletion of related object.
  final pulumi.Input<ObjectReferencePatch?>? related,

  /// Name of the controller that emitted this Event, e.g. `kubernetes.io/kubelet`.
  final pulumi.Input<String?>? reportingController,

  /// ID of the controller instance, e.g. `kubelet-xyzf`.
  final pulumi.Input<String?>? reportingInstance,

  /// Data about the Event series this event represents or nil if it's a singleton Event.
  final pulumi.Input<EventSeriesPatchEventsK8sIoV1beta1?>? series,

  /// Type of this event (Normal, Warning), new types could be added in the future.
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
            EventSeriesPatchEventsK8sIoV1beta1,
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
        EventSeriesPatchEventsK8sIoV1beta1.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
