// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterSecondaryConfig({
  /// Name of the primary cluster must be in the format
  /// 'projects/{project}/locations/{location}/clusters/{cluster_id}'
  required final pulumi.Input<String> primaryClusterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'primaryClusterName': primaryClusterName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      primaryClusterName: pulumi.decodeInput(
        map['primaryClusterName'],
        pulumi.decodeString,
      ),
    );
  }
}
