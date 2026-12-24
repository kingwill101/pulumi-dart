// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppProfileSingleClusterRouting({
  /// If true, CheckAndMutateRow and ReadModifyWriteRow requests are allowed by this app profile.
  /// It is unsafe to send these requests to the same table/row/column in multiple clusters.
  final pulumi.Input<bool?>? allowTransactionalWrites,

  /// The cluster to which read/write requests should be routed.
  required final pulumi.Input<String> clusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowTransactionalWrites': ?allowTransactionalWrites,
      'clusterId': clusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowTransactionalWrites: pulumi.decodeOptionalInput(
        map['allowTransactionalWrites'],
        pulumi.decodeBool,
      ),
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
    );
  }
}
