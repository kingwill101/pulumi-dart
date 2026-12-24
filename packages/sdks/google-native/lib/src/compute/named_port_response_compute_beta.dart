// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The named port. For example: &lt;"http", 80&gt;.
class const NamedPortResponseComputeBeta({
  /// The name for this named port. The name must be 1-63 characters long, and comply with RFC1035.
  required final pulumi.Input<String> name,

  /// The port number, which can be a value between 1 and 65535.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
