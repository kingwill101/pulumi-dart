// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_store_properties.dart';

class const SecretStoreDetails({
  final pulumi.Input<dynamic>? secretStore,
  final pulumi.Input<SecretStoreProperties?>? secretStoreProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretStore': ?secretStore,
      'secretStoreProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SecretStoreProperties,
            Map<String, dynamic>
          >(secretStoreProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretStore: pulumi.decodeOptionalInput(
        map['secretStore'],
        (value) => value,
      ),
      secretStoreProperties: pulumi.decodeOptionalObjectInput(
        map['secretStoreProperties'],
        SecretStoreProperties.fromMap,
      ),
    );
  }
}
