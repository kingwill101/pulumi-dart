// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_admin_v1_workforce_pool_provider_oidc_client_secret_value_response.dart';

/// Representation of a client secret configured for the OIDC provider.
class const GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretResponse({
  /// The value of the client secret.
  required final pulumi.Input<
    GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValueResponse
  >
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          pulumi.Input.mapInputValue<
            GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValueResponse,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeObjectInput(
        map['value'],
        GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValueResponse
            .fromMap,
      ),
    );
  }
}
