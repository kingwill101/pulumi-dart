// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NfsLocationOnPremConfig({
  /// List of ARNs of the DataSync Agents used to connect to the NFS server.
  required final pulumi.Input<List<String>> agentArns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'agentArns': agentArns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentArns: pulumi.decodeInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
