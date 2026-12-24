// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGlobalClusterMember({
  /// ARN of member DB Cluster
  required final pulumi.Input<String> dbClusterArn,

  /// Whether the member is the primary DB Cluster
  required final pulumi.Input<bool> isWriter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbClusterArn': dbClusterArn,
      'isWriter': isWriter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbClusterArn: pulumi.decodeInput(
        map['dbClusterArn'],
        pulumi.decodeString,
      ),
      isWriter: pulumi.decodeInput(map['isWriter'], pulumi.decodeBool),
    );
  }
}
