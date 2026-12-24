// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This is a direct map to the Kubernetes GroupKind type [GroupKind](https://godoc.org/k8s.io/apimachinery/pkg/runtime/schema#GroupKind) and is used for identifying specific "types" of resources to restore.
class const GroupKindResponse({
  /// Optional. API group string of a Kubernetes resource, e.g. "apiextensions.k8s.io", "storage.k8s.io", etc. Note: use empty string for core API group
  required final pulumi.Input<String> resourceGroup,

  /// Optional. Kind of a Kubernetes resource, must be in UpperCamelCase (PascalCase) and singular form. E.g. "CustomResourceDefinition", "StorageClass", etc.
  required final pulumi.Input<String> resourceKind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroup': resourceGroup,
      'resourceKind': resourceKind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceKind: pulumi.decodeInput(
        map['resourceKind'],
        pulumi.decodeString,
      ),
    );
  }
}
