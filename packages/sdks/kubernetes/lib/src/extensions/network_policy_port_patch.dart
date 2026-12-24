import 'package:pulumi/pulumi.dart' as pulumi;

/// DEPRECATED 1.9 - This group version of NetworkPolicyPort is deprecated by networking/v1/NetworkPolicyPort.
class const NetworkPolicyPortPatch({
  /// If specified, the port on the given protocol.  This can either be a numerical or named port on a pod.  If this field is not provided, this matches all port names and numbers. If present, only traffic on the specified protocol AND port will be matched.
  final pulumi.Input<dynamic>? port,

  /// Optional.  The protocol (TCP, UDP, or SCTP) which traffic must match. If not specified, this field defaults to TCP.
  final pulumi.Input<String?>? protocol,
}) {
  /// Typed view of [port].
  pulumi.Output<pulumi.StringOrInt?>? get portValue =>
      port?.toOutput().apply<pulumi.StringOrInt?>(
        (value) => value == null ? null : pulumi.StringOrInt.fromValue(value),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'port': ?port, 'protocol': ?protocol};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      port: pulumi.decodeOptionalInput(map['port'], (value) => value),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
