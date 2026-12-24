// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_map.dart';
import 'resource_map.dart';
import 'scope_map.dart';

/// Schema map for azure monitor for logs.
class const SchemaMap({
  /// Record Map.
  required final pulumi.Input<List<RecordMap>> recordMap,

  /// Resource Map captures information about the entity for which telemetry is recorded. For example, metrics exposed by a Kubernetes container can be linked to a resource that specifies the cluster, namespace, pod, and container name.Resource may capture an entire hierarchy of entity identification. It may describe the host in the cloud and specific container or an application running in the process.
  final pulumi.Input<List<ResourceMap>?>? resourceMap,

  /// A scope map is a logical unit of the application code with which the emitted telemetry can be associated.
  final pulumi.Input<List<ScopeMap>?>? scopeMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordMap':
          pulumi
              .Input.mapInputValue<List<RecordMap>, List<Map<String, dynamic>>>(
            recordMap,
            (value) => pulumi.Input.encodeList<RecordMap, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'resourceMap':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceMap>,
            List<Map<String, dynamic>>
          >(
            resourceMap,
            (value) =>
                pulumi.Input.encodeList<ResourceMap, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scopeMap':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScopeMap>,
            List<Map<String, dynamic>>
          >(
            scopeMap,
            (value) => pulumi.Input.encodeList<ScopeMap, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordMap: pulumi.decodeInput(
        map['recordMap'],
        (value) => pulumi.decodeObjectList(value, RecordMap.fromMap),
      ),
      resourceMap: pulumi.decodeOptionalInput(
        map['resourceMap'],
        (value) => pulumi.decodeObjectList(value, ResourceMap.fromMap),
      ),
      scopeMap: pulumi.decodeOptionalInput(
        map['scopeMap'],
        (value) => pulumi.decodeObjectList(value, ScopeMap.fromMap),
      ),
    );
  }
}
