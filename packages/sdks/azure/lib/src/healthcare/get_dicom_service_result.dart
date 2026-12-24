// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dicom_service_authentication.dart';
import 'get_dicom_service_cor.dart';
import 'get_dicom_service_identity.dart';
import 'get_dicom_service_private_endpoint.dart';
import 'get_dicom_service_storage.dart';

/// Result data returned by getDicomService.
class const GetDicomServiceResult({
  /// The `authentication` block as defined below.
  final List<GetDicomServiceAuthentication>? authentications,

  /// The `cors` block as defined below.
  final List<GetDicomServiceCor>? cors,

  /// If data partitions are enabled or not.
  final bool? dataPartitionsEnabled,

  /// The URL of the key to use for encryption as part of the customer-managed key encryption settings.
  final String? encryptionKeyUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetDicomServiceIdentity>? identities,

  /// The Azure Region where the Healthcare DICOM Service is located.
  final String? location,
  final String? name,
  final List<GetDicomServicePrivateEndpoint>? privateEndpoints,

  /// The url of the Healthcare DICOM Services.
  final String? serviceUrl,

  /// The `storage` block as defined below.
  final List<GetDicomServiceStorage>? storages,

  /// A map of tags assigned to the Healthcare DICOM Service.
  final Map<String, String>? tags,
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentications': ?switch (authentications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDicomServiceAuthentication,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cors': ?switch (cors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDicomServiceCor, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dataPartitionsEnabled': ?dataPartitionsEnabled,
      'encryptionKeyUrl': ?encryptionKeyUrl,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDicomServiceIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'privateEndpoints': ?switch (privateEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDicomServicePrivateEndpoint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceUrl': ?serviceUrl,
      'storages': ?switch (storages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDicomServiceStorage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentications: pulumi.decodeOptional(
        map['authentications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDicomServiceAuthentication.fromMap,
        ),
      ),
      cors: pulumi.decodeOptional(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, GetDicomServiceCor.fromMap),
      ),
      dataPartitionsEnabled: pulumi.decodeOptional(
        map['dataPartitionsEnabled'],
        pulumi.decodeBool,
      ),
      encryptionKeyUrl: pulumi.decodeOptional(
        map['encryptionKeyUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetDicomServiceIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpoints: pulumi.decodeOptional(
        map['privateEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDicomServicePrivateEndpoint.fromMap,
        ),
      ),
      serviceUrl: pulumi.decodeOptional(map['serviceUrl'], pulumi.decodeString),
      storages: pulumi.decodeOptional(
        map['storages'],
        (value) =>
            pulumi.decodeObjectList(value, GetDicomServiceStorage.fromMap),
      ),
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
