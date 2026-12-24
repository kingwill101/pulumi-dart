// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'persistence_configurations.dart';
import 'pipeline.dart';

/// Service Info.
class const Service({
  /// Persistence options to all pipelines in the instance.
  final pulumi.Input<PersistenceConfigurations?>? persistence,

  /// Pipelines belonging to a given pipeline group.
  required final pulumi.Input<List<Pipeline>> pipelines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistence':
          ?pulumi.Input.mapOptionalInputValue<
            PersistenceConfigurations,
            Map<String, dynamic>
          >(persistence, (value) => value.toMap()),
      'pipelines':
          pulumi
              .Input.mapInputValue<List<Pipeline>, List<Map<String, dynamic>>>(
            pipelines,
            (value) => pulumi.Input.encodeList<Pipeline, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistence: pulumi.decodeOptionalObjectInput(
        map['persistence'],
        PersistenceConfigurations.fromMap,
      ),
      pipelines: pulumi.decodeInput(
        map['pipelines'],
        (value) => pulumi.decodeObjectList(value, Pipeline.fromMap),
      ),
    );
  }
}
