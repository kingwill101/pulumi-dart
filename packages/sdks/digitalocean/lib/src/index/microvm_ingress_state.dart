// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MicrovmIngress resources.
class const MicrovmIngressState({
  /// Whether this is the MicroVM's system default URL.
  final pulumi.Input<bool?>? default_,

  /// The assigned hostname, without a scheme.
  final pulumi.Input<String?>? hostname,

  /// The ID of the MicroVM to add the URL to. Changing this forces a new URL.
  final pulumi.Input<String?>? microvmId,

  /// The guest port the URL routes to. Must be one of the MicroVM's `ports`. Defaults to the MicroVM's `httpPort` when omitted. Changing this forces a new URL.
  final pulumi.Input<int?>? port,

  /// The URL status: `PENDING` or `ACTIVE`.
  final pulumi.Input<String?>? status,

  /// The stable identifier of the URL (same as `id`).
  final pulumi.Input<String?>? urlId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'hostname': ?hostname,
      'microvmId': ?microvmId,
      'port': ?port,
      'status': ?status,
      'urlId': ?urlId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      microvmId: pulumi.decodeOptionalInput(
        map['microvmId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      urlId: pulumi.decodeOptionalInput(map['urlId'], pulumi.decodeString),
    );
  }
}
