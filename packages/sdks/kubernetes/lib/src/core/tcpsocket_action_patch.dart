import 'package:pulumi/pulumi.dart' as pulumi;

/// TCPSocketAction describes an action based on opening a socket
class const TCPSocketActionPatch({
  /// Optional: Host name to connect to, defaults to the pod IP.
  final pulumi.Input<String?>? host,

  /// Number or name of the port to access on the container. Number must be in the range 1 to 65535. Name must be an IANA_SVC_NAME.
  final pulumi.Input<dynamic>? port,
}) {
  /// Typed view of [port].
  pulumi.Output<pulumi.StringOrInt?>? get portValue =>
      port?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': ?host, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
    );
  }
}
