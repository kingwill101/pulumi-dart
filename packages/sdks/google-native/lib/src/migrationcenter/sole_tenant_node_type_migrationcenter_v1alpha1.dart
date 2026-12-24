// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A Sole Tenant node type.
class const SoleTenantNodeTypeMigrationcenterV1alpha1({
  /// Name of the Sole Tenant node. Consult https://cloud.google.com/compute/docs/nodes/sole-tenant-nodes
  final pulumi.Input<String?>? nodeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeName': ?nodeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
    );
  }
}
