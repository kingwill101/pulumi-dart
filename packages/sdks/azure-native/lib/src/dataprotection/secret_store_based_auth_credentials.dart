// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_store_resource.dart';

/// Secret store based authentication credentials.
class const SecretStoreBasedAuthCredentials({
  /// Type of the specific object - used for deserializing
  /// Expected value is 'SecretStoreBasedAuthCredentials'.
  required final pulumi.Input<String> objectType,

  /// Secret store resource
  final pulumi.Input<SecretStoreResource?>? secretStoreResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectType': objectType,
      'secretStoreResource':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreResource,
            Map<String, dynamic>
          >(secretStoreResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      secretStoreResource: pulumi.decodeOptionalObjectInput(
        map['secretStoreResource'],
        SecretStoreResource.fromMap,
      ),
    );
  }
}
