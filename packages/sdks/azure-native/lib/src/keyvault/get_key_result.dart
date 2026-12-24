// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_attributes_response.dart';
import 'key_release_policy_response.dart';
import 'rotation_policy_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKey.
class const GetKeyResult({
  /// The attributes of the key.
  final KeyAttributesResponse? attributes,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The elliptic curve name. For valid values, see JsonWebKeyCurveName. Default for EC and EC-HSM keys is P-256
  final String? curveName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,
  final List<String>? keyOps,

  /// The key size in bits. For example: 2048, 3072, or 4096 for RSA. Default for RSA and RSA-HSM keys is 2048. Exception made for bring your own key (BYOK), key exchange keys default to 4096.
  final int? keySize,

  /// The URI to retrieve the current version of the key.
  final String? keyUri,

  /// The URI to retrieve the specific version of the key.
  final String? keyUriWithVersion,

  /// The type of the key. For valid values, see JsonWebKeyType.
  final String? kty,

  /// The supported Azure location where the managed HSM Pool should be created.
  final String? location,

  /// The name of the resource
  final String? name,

  /// Key release policy in response. It will be used for both output and input. Omitted if empty
  final KeyReleasePolicyResponse? releasePolicy,

  /// Key rotation policy in response. It will be used for both output and input. Omitted if empty
  final RotationPolicyResponse? rotationPolicy,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'curveName': ?curveName,
      'id': ?id,
      'keyOps': ?keyOps,
      'keySize': ?keySize,
      'keyUri': ?keyUri,
      'keyUriWithVersion': ?keyUriWithVersion,
      'kty': ?kty,
      'location': ?location,
      'name': ?name,
      'releasePolicy': ?releasePolicy?.toMap(),
      'rotationPolicy': ?rotationPolicy?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeNullableObject(
        map['attributes'],
        KeyAttributesResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      curveName: pulumi.decodeOptional(map['curveName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyOps: pulumi.decodeOptional(
        map['keyOps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keySize: pulumi.decodeOptional(map['keySize'], pulumi.decodeInt),
      keyUri: pulumi.decodeOptional(map['keyUri'], pulumi.decodeString),
      keyUriWithVersion: pulumi.decodeOptional(
        map['keyUriWithVersion'],
        pulumi.decodeString,
      ),
      kty: pulumi.decodeOptional(map['kty'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      releasePolicy: pulumi.decodeNullableObject(
        map['releasePolicy'],
        KeyReleasePolicyResponse.fromMap,
      ),
      rotationPolicy: pulumi.decodeNullableObject(
        map['rotationPolicy'],
        RotationPolicyResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
