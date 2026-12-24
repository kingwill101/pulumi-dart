// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterPscConfig({
  /// Required. The consumer network where the network address of
  /// the discovery endpoint will be reserved, in the form of
  /// projects/{network_project_id_or_number}/global/networks/{network_id}.
  required final pulumi.Input<String> network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'network': network};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
    );
  }
}
