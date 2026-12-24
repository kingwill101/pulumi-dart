// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkIpDhcpBootp({
  /// Specifies a file used for BOOTP configurations.
  final pulumi.Input<String?>? file,

  /// Sets the server address for the BOOTP configuration.
  final pulumi.Input<String?>? server,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'file': ?file, 'server': ?server};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      server: pulumi.decodeOptionalInput(map['server'], pulumi.decodeString),
    );
  }
}
