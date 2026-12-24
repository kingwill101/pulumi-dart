// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'k8s_resource_requirements.dart';

/// The kubernetes scheduling options. It describes restrictions used to help Kubernetes select appropriate nodes to host the database service
class const K8sSchedulingOptions({
  /// The kubernetes resource limits and requests used to restrict or reserve resource usage.
  final pulumi.Input<K8sResourceRequirements?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            K8sResourceRequirements,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        K8sResourceRequirements.fromMap,
      ),
    );
  }
}
