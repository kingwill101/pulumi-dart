// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_properties_response.dart';

class const KeyVaultSecretStorePropertiesResponse({
  required final pulumi.Input<String> inputType,
  final pulumi.Input<String?>? keyvaultName,
  final pulumi.Input<ManagedIdentityPropertiesResponse?>?
  managedIdentityProperties,
  final pulumi.Input<String?>? resourceGroup,
  final pulumi.Input<String?>? secretStoreId,
  final pulumi.Input<String?>? subscriptionId,
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputType': inputType,
      'keyvaultName': ?keyvaultName,
      'managedIdentityProperties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityPropertiesResponse,
            Map<String, dynamic>
          >(managedIdentityProperties, (value) => value.toMap()),
      'resourceGroup': ?resourceGroup,
      'secretStoreId': ?secretStoreId,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputType: pulumi.decodeInput(map['inputType'], pulumi.decodeString),
      keyvaultName: pulumi.decodeOptionalInput(
        map['keyvaultName'],
        pulumi.decodeString,
      ),
      managedIdentityProperties: pulumi.decodeOptionalObjectInput(
        map['managedIdentityProperties'],
        ManagedIdentityPropertiesResponse.fromMap,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      secretStoreId: pulumi.decodeOptionalInput(
        map['secretStoreId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
