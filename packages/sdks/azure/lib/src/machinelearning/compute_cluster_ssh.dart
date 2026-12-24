// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeClusterSsh({
  /// Password of the administrator user account. Changing this forces a new Machine Learning Compute Cluster to be created.
  final pulumi.Input<String?>? adminPassword,

  /// Name of the administrator user account which can be used to SSH to nodes. Changing this forces a new Machine Learning Compute Cluster to be created.
  required final pulumi.Input<String> adminUsername,

  /// SSH public key of the administrator user account. Changing this forces a new Machine Learning Compute Cluster to be created.
  ///
  /// &gt; **Note:** At least one of `adminPassword` and `keyValue` shoud be specified.
  final pulumi.Input<String?>? keyValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': ?adminPassword,
      'adminUsername': adminUsername,
      'keyValue': ?keyValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeOptionalInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      keyValue: pulumi.decodeOptionalInput(
        map['keyValue'],
        pulumi.decodeString,
      ),
    );
  }
}
