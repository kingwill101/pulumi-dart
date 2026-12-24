// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Federated principal for identity providers.
class const FederatedPrincipal({
  /// The federated principal identifier.
  required final pulumi.Input<dynamic> federated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'Federated': federated};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      federated: pulumi.decodeInput(map['Federated'], (value) => value),
    );
  }
}
