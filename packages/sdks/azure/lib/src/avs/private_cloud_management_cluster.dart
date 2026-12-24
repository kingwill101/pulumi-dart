// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateCloudManagementCluster({
  /// A list of hosts in the management cluster.
  final pulumi.Input<List<String>?>? hosts,

  /// The ID of the management cluster.
  final pulumi.Input<int?>? id,

  /// The size of the management cluster. This field can not updated with `internetConnectionEnabled` together.
  required final pulumi.Input<int> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hosts': ?hosts, 'id': ?id, 'size': size};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hosts: pulumi.decodeOptionalInput(
        map['hosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
    );
  }
}
