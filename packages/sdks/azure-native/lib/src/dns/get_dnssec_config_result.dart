// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'signing_key_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDnssecConfig.
class const GetDnssecConfigResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The etag of the DNSSEC configuration.
  final String? etag,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Provisioning State of the DNSSEC configuration.
  final String? provisioningState,

  /// The list of signing keys.
  final List<SigningKeyResponse>? signingKeys,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'signingKeys': ?switch (signingKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SigningKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      signingKeys: pulumi.decodeOptional(
        map['signingKeys'],
        (value) => pulumi.decodeObjectList(value, SigningKeyResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
