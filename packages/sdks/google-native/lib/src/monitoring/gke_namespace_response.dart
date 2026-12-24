// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GKE Namespace. The field names correspond to the resource metadata labels on monitored resources that fall under a namespace (for example, k8s_container or k8s_pod).
class const GkeNamespaceResponse({
  /// The name of the parent cluster.
  required final pulumi.Input<String> clusterName,

  /// The location of the parent cluster. This may be a zone or region.
  required final pulumi.Input<String> location,

  /// The name of this namespace.
  required final pulumi.Input<String> namespaceName,

  /// The project this resource lives in. For legacy services migrated from the Custom type, this may be a distinct project from the one parenting the service itself.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'location': location,
      'namespaceName': namespaceName,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
