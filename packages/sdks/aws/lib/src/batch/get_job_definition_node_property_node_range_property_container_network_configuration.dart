// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerNetworkConfiguration({
  /// Whether the job has a public IP address.
  required final pulumi.Input<bool> assignPublicIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'assignPublicIp': assignPublicIp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignPublicIp: pulumi.decodeInput(
        map['assignPublicIp'],
        pulumi.decodeBool,
      ),
    );
  }
}
