// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InternalRangeMigration({
  /// Resource path as an URI of the source resource, for example a subnet.
  /// The project for the source resource should match the project for the
  /// InternalRange.
  /// An example /projects/{project}/regions/{region}/subnetworks/{subnet}
  required final pulumi.Input<String> source,

  /// Resource path of the target resource. The target project can be
  /// different, as in the cases when migrating to peer networks. The resource
  /// may not exist yet.
  /// For example /projects/{project}/regions/{region}/subnetworks/{subnet}
  required final pulumi.Input<String> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'source': source, 'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
    );
  }
}
