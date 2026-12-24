// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GlobalClusterGlobalClusterMember({
  /// ARN of member DB Cluster.
  final pulumi.Input<String?>? dbClusterArn,

  /// Whether the member is the primary DB Cluster.
  final pulumi.Input<bool?>? isWriter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbClusterArn': ?dbClusterArn,
      'isWriter': ?isWriter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbClusterArn: pulumi.decodeOptionalInput(
        map['dbClusterArn'],
        pulumi.decodeString,
      ),
      isWriter: pulumi.decodeOptionalInput(map['isWriter'], pulumi.decodeBool),
    );
  }
}
