// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_configuration.dart';
import 'encryption.dart';
import 'service_managed_identity_identity.dart';
import 'storage_configuration.dart';

/// {@template pulumi_healthcareapis_dicom_service_args_doc}
/// The set of arguments for DicomService.
/// {@endtemplate}
/// {@macro pulumi_healthcareapis_dicom_service_args_doc}
class const DicomServiceArgs({
  /// Dicom Service Cors configuration.
  final pulumi.Input<CorsConfiguration?>? corsConfiguration,

  /// The name of DICOM Service resource.
  final pulumi.Input<String?>? dicomServiceName,

  /// If data partitions is enabled or not.
  final pulumi.Input<bool?>? enableDataPartitions,

  /// The encryption settings of the DICOM service
  final pulumi.Input<Encryption?>? encryption,

  /// Setting indicating whether the service has a managed identity associated with it.
  final pulumi.Input<ServiceManagedIdentityIdentity?>? identity,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group that contains the service instance.
  required final pulumi.Input<String> resourceGroupName,

  /// The configuration of external storage account
  final pulumi.Input<StorageConfiguration?>? storageConfiguration,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of workspace resource.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            CorsConfiguration,
            Map<String, dynamic>
          >(corsConfiguration, (value) => value.toMap()),
      'dicomServiceName': ?dicomServiceName,
      'enableDataPartitions': ?enableDataPartitions,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<Encryption, Map<String, dynamic>>(
            encryption,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceManagedIdentityIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            StorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corsConfiguration: pulumi.decodeOptionalObjectInput(
        map['corsConfiguration'],
        CorsConfiguration.fromMap,
      ),
      dicomServiceName: pulumi.decodeOptionalInput(
        map['dicomServiceName'],
        pulumi.decodeString,
      ),
      enableDataPartitions: pulumi.decodeOptionalInput(
        map['enableDataPartitions'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        Encryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceManagedIdentityIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        StorageConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
