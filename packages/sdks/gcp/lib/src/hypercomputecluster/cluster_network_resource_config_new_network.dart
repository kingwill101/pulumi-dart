// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterNetworkResourceConfigNewNetwork({
  /// Description of the network. Maximum of 2048 characters.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// Name of the network, in the format
  /// `projects/{project}/global/networks/{network}`.
  required final pulumi.Input<String> network,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description, 'network': network};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
    );
  }
}
