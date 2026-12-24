// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerPort({
  /// Port exposed out of the container. If not given a free random port `&gt;= 32768` will be used.
  final pulumi.Input<int?>? external,

  /// Port within the container.
  required final pulumi.Input<int> internal,

  /// IP address/mask that can access this port. Defaults to `0.0.0.0`.
  final pulumi.Input<String?>? ip,

  /// Protocol that can be used over this port. Defaults to `tcp`.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'external': ?external,
      'internal': internal,
      'ip': ?ip,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      external: pulumi.decodeOptionalInput(map['external'], pulumi.decodeInt),
      internal: pulumi.decodeInput(map['internal'], pulumi.decodeInt),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
