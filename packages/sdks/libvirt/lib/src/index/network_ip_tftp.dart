// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkIpTftp({
  /// Defines the root directory for TFTP services provided by the network.
  final pulumi.Input<String?>? root,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'root': ?root};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      root: pulumi.decodeOptionalInput(map['root'], pulumi.decodeString),
    );
  }
}
