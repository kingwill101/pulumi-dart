// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultDeploymentConfigsProductionDurableObjectNamespaces({
  /// ID of the Durable Object namespace.
  required final pulumi.Input<String> namespaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaceId': namespaceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
    );
  }
}
