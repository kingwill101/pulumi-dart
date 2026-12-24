// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dicom_service_cors.dart';
import 'dicom_service_identity.dart';
import 'dicom_service_storage.dart';

/// {@template pulumi_healthcare_dicom_service_dicom_service_args_doc}
/// The set of arguments for DicomService.
/// {@endtemplate}
/// {@macro pulumi_healthcare_dicom_service_dicom_service_args_doc}
class const DicomServiceArgs({
  /// A `cors` block as defined below.
  final pulumi.Input<DicomServiceCors?>? cors,

  /// If data partitions are enabled or not. Defaults to `false`. Changing this forces a new Healthcare DICOM Service to be created.
  final pulumi.Input<bool?>? dataPartitionsEnabled,

  /// The URL of the key to use for encryption as part of the customer-managed key encryption settings. For more details, refer to the [Azure Customer-Managed Keys Overview](https://learn.microsoft.com/en-us/azure/storage/common/customer-managed-keys-overview).
  final pulumi.Input<String?>? encryptionKeyUrl,

  /// An `identity` block as defined below.
  final pulumi.Input<DicomServiceIdentity?>? identity,

  /// Specifies the Azure Region where the Healthcare DICOM Service should be created. Changing this forces a new Healthcare DICOM Service to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Healthcare DICOM Service. Changing this forces a new Healthcare DICOM Service to be created.
  final pulumi.Input<String?>? name,

  /// Whether to enabled public networks when data plane traffic coming from public networks while private endpoint is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// A `storage` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<DicomServiceStorage?>? storage,

  /// A mapping of tags to assign to the Healthcare DICOM Service.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the ID of the Healthcare Workspace where the Healthcare DICOM Service should exist. Changing this forces a new Healthcare DICOM Service to be created.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            DicomServiceCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'dataPartitionsEnabled': ?dataPartitionsEnabled,
      'encryptionKeyUrl': ?encryptionKeyUrl,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DicomServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            DicomServiceStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'tags': ?tags,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        DicomServiceCors.fromMap,
      ),
      dataPartitionsEnabled: pulumi.decodeOptionalInput(
        map['dataPartitionsEnabled'],
        pulumi.decodeBool,
      ),
      encryptionKeyUrl: pulumi.decodeOptionalInput(
        map['encryptionKeyUrl'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DicomServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        DicomServiceStorage.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
