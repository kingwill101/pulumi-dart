import 'package:pulumi/pulumi.dart' as pulumi;

/// Federated principal for identity providers.
class const FederatedPrincipal({
  /// The federated principal identifier.
  required final pulumi.Input<dynamic> federated,
}) {
  /// Typed view of [federated].
  pulumi.Output<pulumi.Union<String, List<String>>> get federatedValue =>
      federated.toOutput().apply<pulumi.Union<String, List<String>>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, List<String>>.fromT0(item),
          List item => pulumi.Union<String, List<String>>.fromT1(
            pulumi.decodeList(item, pulumi.decodeString),
          ),
          _ => throw FormatException('Invalid value for federated'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'Federated': federated};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      federated: pulumi.decodeInput(map['Federated'], (value) => value),
    );
  }
}
