// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MicrovmUrl({
  /// Whether this is the default URL.
  final pulumi.Input<bool?>? default_,

  /// The hostname, without a scheme.
  final pulumi.Input<String?>? hostname,

  /// The stable identifier of the URL.
  final pulumi.Input<String?>? id,

  /// The guest port the URL forwards to.
  final pulumi.Input<int?>? port,

  /// The URL status: `PENDING` or `ACTIVE`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'hostname': ?hostname,
      'id': ?id,
      'port': ?port,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
