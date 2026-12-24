// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_pool_provider_oidc_client_secret_value.dart';

class const WorkforcePoolProviderOidcClientSecret({
  /// The value of the client secret.
  /// Structure is documented below.
  final pulumi.Input<WorkforcePoolProviderOidcClientSecretValue?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforcePoolProviderOidcClientSecretValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        WorkforcePoolProviderOidcClientSecretValue.fromMap,
      ),
    );
  }
}
