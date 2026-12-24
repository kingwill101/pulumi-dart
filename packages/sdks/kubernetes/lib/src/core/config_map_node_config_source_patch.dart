// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ConfigMapNodeConfigSource contains the information to reference a ConfigMap as a config source for the Node. This API is deprecated since 1.22: https://git.k8s.io/enhancements/keps/sig-node/281-dynamic-kubelet-configuration
class const ConfigMapNodeConfigSourcePatch({
  /// KubeletConfigKey declares which key of the referenced ConfigMap corresponds to the KubeletConfiguration structure This field is required in all cases.
  final pulumi.Input<String?>? kubeletConfigKey,

  /// Name is the metadata.name of the referenced ConfigMap. This field is required in all cases.
  final pulumi.Input<String?>? name,

  /// Namespace is the metadata.namespace of the referenced ConfigMap. This field is required in all cases.
  final pulumi.Input<String?>? namespace,

  /// ResourceVersion is the metadata.ResourceVersion of the referenced ConfigMap. This field is forbidden in Node.Spec, and required in Node.Status.
  final pulumi.Input<String?>? resourceVersion,

  /// UID is the metadata.UID of the referenced ConfigMap. This field is forbidden in Node.Spec, and required in Node.Status.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeletConfigKey': ?kubeletConfigKey,
      'name': ?name,
      'namespace': ?namespace,
      'resourceVersion': ?resourceVersion,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeletConfigKey: pulumi.decodeOptionalInput(
        map['kubeletConfigKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      resourceVersion: pulumi.decodeOptionalInput(
        map['resourceVersion'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
