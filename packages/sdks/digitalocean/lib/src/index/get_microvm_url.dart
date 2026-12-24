// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmUrl({
  /// Whether this is the default URL.
  required final pulumi.Input<bool> default_,

  /// The hostname, without a scheme.
  required final pulumi.Input<String> hostname,

  /// The ID of the MicroVM.
  required final pulumi.Input<String> id,

  /// The guest port the URL forwards to.
  required final pulumi.Input<int> port,

  /// The URL status: `PENDING` or `ACTIVE`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': default_,
      'hostname': hostname,
      'id': id,
      'port': port,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
