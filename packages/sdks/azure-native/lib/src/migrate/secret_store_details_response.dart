// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_store_properties_response.dart';

class const SecretStoreDetailsResponse({
  final pulumi.Input<String?>? secretStore,
  final pulumi.Input<SecretStorePropertiesResponse?>? secretStoreProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretStore': ?secretStore,
      'secretStoreProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStorePropertiesResponse,
            Map<String, dynamic>
          >(secretStoreProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretStore: pulumi.decodeOptionalInput(
        map['secretStore'],
        pulumi.decodeString,
      ),
      secretStoreProperties: pulumi.decodeOptionalObjectInput(
        map['secretStoreProperties'],
        SecretStorePropertiesResponse.fromMap,
      ),
    );
  }
}
