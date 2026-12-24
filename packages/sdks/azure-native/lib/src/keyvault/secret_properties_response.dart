// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_attributes_response.dart';

/// Properties of the secret
class const SecretPropertiesResponse({
  /// The attributes of the secret.
  final pulumi.Input<SecretAttributesResponse?>? attributes,

  /// The content type of the secret.
  final pulumi.Input<String?>? contentType,

  /// The URI to retrieve the current version of the secret.
  required final pulumi.Input<String> secretUri,

  /// The URI to retrieve the specific version of the secret.
  required final pulumi.Input<String> secretUriWithVersion,

  /// The value of the secret. NOTE: 'value' will never be returned from the service, as APIs using this model are is intended for internal use in ARM deployments. Users should use the data-plane REST service for interaction with vault secrets.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            SecretAttributesResponse,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'contentType': ?contentType,
      'secretUri': secretUri,
      'secretUriWithVersion': secretUriWithVersion,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        SecretAttributesResponse.fromMap,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      secretUri: pulumi.decodeInput(map['secretUri'], pulumi.decodeString),
      secretUriWithVersion: pulumi.decodeInput(
        map['secretUriWithVersion'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
