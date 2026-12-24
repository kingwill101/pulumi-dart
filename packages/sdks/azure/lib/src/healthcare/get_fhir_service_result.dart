// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_fhir_service_authentication.dart';
import 'get_fhir_service_cor.dart';
import 'get_fhir_service_identity.dart';

/// Result data returned by getFhirService.
class const GetFhirServiceResult({
  /// The list of the access policies of the service instance.
  final List<String>? accessPolicyObjectIds,

  /// The `authentication` block as defined below.
  final List<GetFhirServiceAuthentication>? authentications,

  /// The name of the storage account which the operation configuration information is exported to.
  final String? configurationExportStorageAccountName,

  /// The list of azure container registry settings used for convert data operation of the service instance.
  final List<String>? containerRegistryLoginServerUrls,

  /// The `cors` block as defined below.
  final List<GetFhirServiceCor>? cors,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The `identity` block as defined below.
  final List<GetFhirServiceIdentity>? identities,

  /// The kind of the Healthcare FHIR Service.
  final String? kind,

  /// The Azure Region where the Healthcare FHIR Service is located.
  final String? location,
  final String? name,

  /// The map of tags assigned to the Healthcare FHIR Service.
  final Map<String, String>? tags,
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyObjectIds': ?accessPolicyObjectIds,
      'authentications': ?switch (authentications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFhirServiceAuthentication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'configurationExportStorageAccountName':
          ?configurationExportStorageAccountName,
      'containerRegistryLoginServerUrls': ?containerRegistryLoginServerUrls,
      'cors': ?switch (cors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFhirServiceCor, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFhirServiceIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyObjectIds: pulumi.decodeOptional(
        map['accessPolicyObjectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authentications: pulumi.decodeOptional(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFhirServiceAuthentication.fromMap,
        ),
      ),
      configurationExportStorageAccountName: pulumi.decodeOptional(
        map['configurationExportStorageAccountName'],
        pulumi.decodeString,
      ),
      containerRegistryLoginServerUrls: pulumi.decodeOptional(
        map['containerRegistryLoginServerUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cors: pulumi.decodeOptional(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, GetFhirServiceCor.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetFhirServiceIdentity.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
