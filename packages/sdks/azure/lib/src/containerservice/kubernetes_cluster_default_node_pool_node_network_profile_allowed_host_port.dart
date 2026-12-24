// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterDefaultNodePoolNodeNetworkProfileAllowedHostPort({
  /// Specifies the end of the port range.
  final pulumi.Input<int?>? portEnd,

  /// Specifies the start of the port range.
  final pulumi.Input<int?>? portStart,

  /// Specifies the protocol of the port range. Possible values are `TCP` and `UDP`.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portEnd': ?portEnd,
      'portStart': ?portStart,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portEnd: pulumi.decodeOptionalInput(map['portEnd'], pulumi.decodeInt),
      portStart: pulumi.decodeOptionalInput(map['portStart'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
