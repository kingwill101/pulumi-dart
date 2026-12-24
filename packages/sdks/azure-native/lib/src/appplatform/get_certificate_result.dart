import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_certificate_properties_response.dart';
import 'key_vault_certificate_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource Id for the resource.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// Properties of the certificate resource payload.
  final dynamic properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The type of the resource.
  final String? type,
}) {
  /// Typed view of [properties].
  GetCertificateResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetCertificateResultPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetCertificateResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetCertificateResultPropertiesUnion item => item,
    ContentCertificatePropertiesResponse item =>
      GetCertificateResultPropertiesUnionAsContentCertificatePropertiesResponse(
        item,
      ),
    KeyVaultCertificatePropertiesResponse item =>
      GetCertificateResultPropertiesUnionAsKeyVaultCertificatePropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetCertificateResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetCertificateResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'ContentCertificate' =>
      GetCertificateResultPropertiesUnionAsContentCertificatePropertiesResponse(
        ContentCertificatePropertiesResponse.fromMap(map),
      ),
    'KeyVaultCertificate' =>
      GetCertificateResultPropertiesUnionAsKeyVaultCertificatePropertiesResponse(
        KeyVaultCertificatePropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetCertificateResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetCertificateResultPropertiesUnionAsContentCertificatePropertiesResponse(
  final ContentCertificatePropertiesResponse value,
) extends GetCertificateResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ContentCertificate',
    ...value.toMap(),
  };
}

final class const GetCertificateResultPropertiesUnionAsKeyVaultCertificatePropertiesResponse(
  final KeyVaultCertificatePropertiesResponse value,
) extends GetCertificateResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'KeyVaultCertificate',
    ...value.toMap(),
  };
}
