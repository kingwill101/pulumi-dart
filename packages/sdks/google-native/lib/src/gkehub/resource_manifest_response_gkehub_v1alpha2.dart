// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ResourceManifest represents a single Kubernetes resource to be applied to the cluster.
class const ResourceManifestResponseGkehubV1alpha2({
  /// Whether the resource provided in the manifest is `cluster_scoped`. If unset, the manifest is assumed to be namespace scoped. This field is used for REST mapping when applying the resource in a cluster.
  required final pulumi.Input<bool> clusterScoped,

  /// YAML manifest of the resource.
  required final pulumi.Input<String> manifest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterScoped': clusterScoped,
      'manifest': manifest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterScoped: pulumi.decodeInput(
        map['clusterScoped'],
        pulumi.decodeBool,
      ),
      manifest: pulumi.decodeInput(map['manifest'], pulumi.decodeString),
    );
  }
}
