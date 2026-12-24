// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_kubernetes_service_versions_get_kubernetes_service_versions_args_doc}
/// Arguments for getKubernetesServiceVersions.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_kubernetes_service_versions_get_kubernetes_service_versions_args_doc}
class const GetKubernetesServiceVersionsArgs({
  /// Should Preview versions of Kubernetes in AKS be included? Defaults to `true`
  final pulumi.Input<bool?>? includePreview,

  /// Specifies the location in which to query for versions.
  required final pulumi.Input<String> location,

  /// A prefix filter for the versions of Kubernetes which should be returned; for example `1.` will return `1.9` to `1.14`, whereas `1.12` will return `1.12.2`.
  final pulumi.Input<String?>? versionPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includePreview': ?includePreview,
      'location': location,
      'versionPrefix': ?versionPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includePreview: pulumi.decodeOptionalInput(
        map['includePreview'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      versionPrefix: pulumi.decodeOptionalInput(
        map['versionPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
