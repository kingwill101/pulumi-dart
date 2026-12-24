// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigGceClusterConfigNodeGroupAffinity({
  /// The URI of a sole-tenant node group resource that the cluster will be created on.
  required final pulumi.Input<String> nodeGroupUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeGroupUri': nodeGroupUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeGroupUri: pulumi.decodeInput(
        map['nodeGroupUri'],
        pulumi.decodeString,
      ),
    );
  }
}
