// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterEncryptionDetail({
  /// The status of encryption for the DSQL Cluster.
  required final pulumi.Input<String> encryptionStatus,

  /// The type of encryption that protects the data on the DSQL Cluster.
  required final pulumi.Input<String> encryptionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionStatus': encryptionStatus,
      'encryptionType': encryptionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionStatus: pulumi.decodeInput(
        map['encryptionStatus'],
        pulumi.decodeString,
      ),
      encryptionType: pulumi.decodeInput(
        map['encryptionType'],
        pulumi.decodeString,
      ),
    );
  }
}
