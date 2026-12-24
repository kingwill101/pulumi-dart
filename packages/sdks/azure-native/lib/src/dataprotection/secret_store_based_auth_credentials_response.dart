// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_store_resource_response.dart';

/// Secret store based authentication credentials.
class const SecretStoreBasedAuthCredentialsResponse({
  /// Type of the specific object - used for deserializing
  /// Expected value is 'SecretStoreBasedAuthCredentials'.
  required final pulumi.Input<String> objectType,

  /// Secret store resource
  final pulumi.Input<SecretStoreResourceResponse?>? secretStoreResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectType': objectType,
      'secretStoreResource':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreResourceResponse,
            Map<String, dynamic>
          >(secretStoreResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      secretStoreResource: pulumi.decodeOptionalObjectInput(
        map['secretStoreResource'],
        SecretStoreResourceResponse.fromMap,
      ),
    );
  }
}
