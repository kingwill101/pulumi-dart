// ignore_for_file: unused_element, unnecessary_cast

import 'key_attributes_response.dart';
import 'key_release_policy_response.dart';
import 'rotation_policy_response.dart';
import 'system_data_response.dart';

/// Result data returned by getKey.
class GetKeyResult {
  /// The attributes of the key.
  final KeyAttributesResponse? attributes;
  /// The Azure API version of the resource.
  final String? azureApiVersion;
  /// The elliptic curve name. For valid values, see JsonWebKeyCurveName. Default for EC and EC-HSM keys is P-256
  final String? curveName;
  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;
  final List<String>? keyOps;
  /// The key size in bits. For example: 2048, 3072, or 4096 for RSA. Default for RSA and RSA-HSM keys is 2048. Exception made for bring your own key (BYOK), key exchange keys default to 4096.
  final int? keySize;
  /// The URI to retrieve the current version of the key.
  final String? keyUri;
  /// The URI to retrieve the specific version of the key.
  final String? keyUriWithVersion;
  /// The type of the key. For valid values, see JsonWebKeyType.
  final String? kty;
  /// The supported Azure location where the managed HSM Pool should be created.
  final String? location;
  /// The name of the resource
  final String? name;
  /// Key release policy in response. It will be used for both output and input. Omitted if empty
  final KeyReleasePolicyResponse? releasePolicy;
  /// Key rotation policy in response. It will be used for both output and input. Omitted if empty
  final RotationPolicyResponse? rotationPolicy;
  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;
  /// Resource tags
  final Map<String, String>? tags;
  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetKeyResult].
  /// [attributes] The attributes of the key.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [curveName] The elliptic curve name. For valid values, see JsonWebKeyCurveName. Default for EC and EC-HSM keys is P-256
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [keyOps] Optional.
  /// [keySize] The key size in bits. For example: 2048, 3072, or 4096 for RSA. Default for RSA and RSA-HSM keys is 2048. Exception made for bring your own key (BYOK), key exchange keys default to 4096.
  /// [keyUri] The URI to retrieve the current version of the key.
  /// [keyUriWithVersion] The URI to retrieve the specific version of the key.
  /// [kty] The type of the key. For valid values, see JsonWebKeyType.
  /// [location] The supported Azure location where the managed HSM Pool should be created.
  /// [name] The name of the resource
  /// [releasePolicy] Key release policy in response. It will be used for both output and input. Omitted if empty
  /// [rotationPolicy] Key rotation policy in response. It will be used for both output and input. Omitted if empty
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  const GetKeyResult({
    this.attributes,
    this.azureApiVersion,
    this.curveName,
    this.id,
    this.keyOps,
    this.keySize,
    this.keyUri,
    this.keyUriWithVersion,
    this.kty,
    this.location,
    this.name,
    this.releasePolicy,
    this.rotationPolicy,
    this.systemData,
    this.tags,
    this.type,
  });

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

  factory GetKeyResult.fromMap(Map<String, dynamic> map) {
    return GetKeyResult(
      attributes: (() { final guardedValue = map['attributes']; if (guardedValue == null) return null; return KeyAttributesResponse.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      azureApiVersion: (() { final guardedValue = map['azureApiVersion']; if (guardedValue == null) return null; return guardedValue as String; })(),
      curveName: (() { final guardedValue = map['curveName']; if (guardedValue == null) return null; return guardedValue as String; })(),
      id: (() { final guardedValue = map['id']; if (guardedValue == null) return null; return guardedValue as String; })(),
      keyOps: (() { final guardedValue = map['keyOps']; if (guardedValue == null) return null; return (guardedValue as List).cast<String>(); })(),
      keySize: (() { final guardedValue = map['keySize']; if (guardedValue == null) return null; return ((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue); })(),
      keyUri: (() { final guardedValue = map['keyUri']; if (guardedValue == null) return null; return guardedValue as String; })(),
      keyUriWithVersion: (() { final guardedValue = map['keyUriWithVersion']; if (guardedValue == null) return null; return guardedValue as String; })(),
      kty: (() { final guardedValue = map['kty']; if (guardedValue == null) return null; return guardedValue as String; })(),
      location: (() { final guardedValue = map['location']; if (guardedValue == null) return null; return guardedValue as String; })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return guardedValue as String; })(),
      releasePolicy: (() { final guardedValue = map['releasePolicy']; if (guardedValue == null) return null; return KeyReleasePolicyResponse.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      rotationPolicy: (() { final guardedValue = map['rotationPolicy']; if (guardedValue == null) return null; return RotationPolicyResponse.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      systemData: (() { final guardedValue = map['systemData']; if (guardedValue == null) return null; return SystemDataResponse.fromMap((guardedValue as Map).cast<String, dynamic>()); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return (guardedValue as Map).cast<String, String>(); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}
