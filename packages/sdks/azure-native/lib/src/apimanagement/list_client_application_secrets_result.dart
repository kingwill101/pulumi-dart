// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_application_secrets_contract_response_entra.dart';

/// Result data returned by listClientApplicationSecrets.
class const ListClientApplicationSecretsResult({
  /// Microsoft EntraID client application secrets
  final ClientApplicationSecretsContractResponseEntra? entra,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entra': ?entra?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entra: pulumi.decodeNullableObject(
        map['entra'],
        ClientApplicationSecretsContractResponseEntra.fromMap,
      ),
    );
  }
}
