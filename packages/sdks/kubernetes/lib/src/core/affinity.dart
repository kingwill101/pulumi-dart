// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_affinity.dart';
import 'pod_affinity.dart';
import 'pod_anti_affinity.dart';

/// Affinity is a group of affinity scheduling rules.
class const Affinity({
  /// Describes node affinity scheduling rules for the pod.
  final pulumi.Input<NodeAffinity?>? nodeAffinity,

  /// Describes pod affinity scheduling rules (e.g. co-locate this pod in the same node, zone, etc. as some other pod(s)).
  final pulumi.Input<PodAffinity?>? podAffinity,

  /// Describes pod anti-affinity scheduling rules (e.g. avoid putting this pod in the same node, zone, etc. as some other pod(s)).
  final pulumi.Input<PodAntiAffinity?>? podAntiAffinity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            NodeAffinity,
            Map<String, dynamic>
          >(nodeAffinity, (value) => value.toMap()),
      'podAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            PodAffinity,
            Map<String, dynamic>
          >(podAffinity, (value) => value.toMap()),
      'podAntiAffinity':
          ?pulumi.Input.mapOptionalInputValue<
            PodAntiAffinity,
            Map<String, dynamic>
          >(podAntiAffinity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeAffinity: pulumi.decodeOptionalObjectInput(
        map['nodeAffinity'],
        NodeAffinity.fromMap,
      ),
      podAffinity: pulumi.decodeOptionalObjectInput(
        map['podAffinity'],
        PodAffinity.fromMap,
      ),
      podAntiAffinity: pulumi.decodeOptionalObjectInput(
        map['podAntiAffinity'],
        PodAntiAffinity.fromMap,
      ),
    );
  }
}
