// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_admin_v1_workforce_pool_provider_oidc_client_secret_value.dart';

/// Representation of a client secret configured for the OIDC provider.
class const GoogleIamAdminV1WorkforcePoolProviderOidcClientSecret({
  /// The value of the client secret.
  final pulumi.Input<
    GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValue?
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        GoogleIamAdminV1WorkforcePoolProviderOidcClientSecretValue.fromMap,
      ),
    );
  }
}
