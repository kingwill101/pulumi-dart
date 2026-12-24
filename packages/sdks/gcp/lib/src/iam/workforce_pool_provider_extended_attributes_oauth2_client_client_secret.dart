// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workforce_pool_provider_extended_attributes_oauth2_client_client_secret_value.dart';

class const WorkforcePoolProviderExtendedAttributesOauth2ClientClientSecret({
  /// The value of the client secret.
  /// Structure is documented below.
  final pulumi.Input<
    WorkforcePoolProviderExtendedAttributesOauth2ClientClientSecretValue?
  >?
  value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            WorkforcePoolProviderExtendedAttributesOauth2ClientClientSecretValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        WorkforcePoolProviderExtendedAttributesOauth2ClientClientSecretValue
            .fromMap,
      ),
    );
  }
}
