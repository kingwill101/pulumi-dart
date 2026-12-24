import 'package:pulumi/pulumi.dart' as pulumi;

/// IAM roles that can be assumed by an AWS service are called service roles. Service roles must include a trust policy. A service principal is an identifier that is used to grant permissions to a service.
class const ServicePrincipal({
  /// The service principal identifier.
  required final pulumi.Input<dynamic> service,
}) {
  /// Typed view of [service].
  pulumi.Output<pulumi.Union<String, List<String>>> get serviceValue =>
      service.toOutput().apply<pulumi.Union<String, List<String>>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for service'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'Service': service};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(service: pulumi.decodeInput(map['Service'], (value) => value));
  }
}
