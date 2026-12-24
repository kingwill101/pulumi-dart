// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterVirtualClusterConfigKubernetesClusterConfigKubernetesSoftwareConfig({
  /// The components that should be installed in this Dataproc cluster. The key must be a string from the
  /// KubernetesComponent enumeration. The value is the version of the software to be installed. At least one entry must be specified.
  /// * **NOTE** : `component_version[SPARK]` is mandatory to set, or the creation of the cluster will fail.
  required final pulumi.Input<Map<String, String>> componentVersion,

  /// The properties to set on daemon config files. Property keys are specified in prefix:property format,
  /// for example spark:spark.kubernetes.container.image.
  final pulumi.Input<Map<String, String>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentVersion': componentVersion,
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentVersion: pulumi.decodeInput(
        map['componentVersion'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
