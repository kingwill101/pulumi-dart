// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestorePlanRestoreConfigClusterResourceRestoreScopeExcludedGroupKind({
  /// API Group string of a Kubernetes resource, e.g.
  /// "apiextensions.k8s.io", "storage.k8s.io", etc.
  /// Use empty string for core group.
  final pulumi.Input<String?>? resourceGroup,

  /// Kind of a Kubernetes resource, e.g.
  /// "CustomResourceDefinition", "StorageClass", etc.
  final pulumi.Input<String?>? resourceKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroup': ?resourceGroup,
      'resourceKind': ?resourceKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceKind: pulumi.decodeOptionalInput(
        map['resourceKind'],
        pulumi.decodeString,
      ),
    );
  }
}
