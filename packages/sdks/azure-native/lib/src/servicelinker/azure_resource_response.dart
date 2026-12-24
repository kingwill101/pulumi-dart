// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_properties_response.dart';

/// The azure resource info when target service type is AzureResource
class const AzureResourceResponse({
  /// The Id of azure resource.
  final pulumi.Input<String?>? id,

  /// The azure resource connection related properties.
  final pulumi.Input<AzureKeyVaultPropertiesResponse?>? resourceProperties,

  /// The target service type.
  /// Expected value is 'AzureResource'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'resourceProperties':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(resourceProperties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      resourceProperties: pulumi.decodeOptionalObjectInput(
        map['resourceProperties'],
        AzureKeyVaultPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
