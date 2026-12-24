// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scope_cluster_response.dart';
import 'scope_namespace_response.dart';

/// Scope of the extension. It can be either Cluster or Namespace; but not both.
class const ScopeResponse({
  /// Specifies that the scope of the extension is Cluster
  final pulumi.Input<ScopeClusterResponse?>? cluster,

  /// Specifies that the scope of the extension is Namespace
  final pulumi.Input<ScopeNamespaceResponse?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cluster':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeClusterResponse,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
      'namespace':
          ?pulumi.Input.mapOptionalInputValue<
            ScopeNamespaceResponse,
            Map<String, dynamic>
          >(namespace, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cluster: pulumi.decodeOptionalObjectInput(
        map['cluster'],
        ScopeClusterResponse.fromMap,
      ),
      namespace: pulumi.decodeOptionalObjectInput(
        map['namespace'],
        ScopeNamespaceResponse.fromMap,
      ),
    );
  }
}
