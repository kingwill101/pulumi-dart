// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupContainerReadinessProbeHttpGet({
  /// A map of HTTP headers used to access on the container. Changing this forces a new resource to be created.
  final pulumi.Input<Map<String, String>?>? httpHeaders,

  /// Path to access on the HTTP server. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? path,

  /// Number of the port to access on the container. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? port,

  /// Scheme to use for connecting to the host. Possible values are `Http` and `Https`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? scheme,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaders': ?httpHeaders,
      'path': ?path,
      'port': ?port,
      'scheme': ?scheme,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      scheme: pulumi.decodeOptionalInput(map['scheme'], pulumi.decodeString),
    );
  }
}
