// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key_response.dart';
import 'namespaced_names_response.dart';
import 'namespaces_response.dart';

/// BackupConfig defines the configuration of Backups created via this BackupPlan.
class const BackupConfigResponse({
  /// If True, include all namespaced resources
  required final pulumi.Input<bool> allNamespaces,

  /// Optional. This defines a customer managed encryption key that will be used to encrypt the "config" portion (the Kubernetes resources) of Backups created via this plan. Default (empty): Config backup artifacts will not be encrypted.
  required final pulumi.Input<EncryptionKeyResponse> encryptionKey,

  /// Optional. This flag specifies whether Kubernetes Secret resources should be included when they fall into the scope of Backups. Default: False
  required final pulumi.Input<bool> includeSecrets,

  /// Optional. This flag specifies whether volume data should be backed up when PVCs are included in the scope of a Backup. Default: False
  required final pulumi.Input<bool> includeVolumeData,

  /// If set, include just the resources referenced by the listed ProtectedApplications.
  required final pulumi.Input<NamespacedNamesResponse> selectedApplications,

  /// If set, include just the resources in the listed namespaces.
  required final pulumi.Input<NamespacesResponse> selectedNamespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allNamespaces': allNamespaces,
      'encryptionKey':
          pulumi.Input.mapInputValue<
            EncryptionKeyResponse,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'includeSecrets': includeSecrets,
      'includeVolumeData': includeVolumeData,
      'selectedApplications':
          pulumi.Input.mapInputValue<
            NamespacedNamesResponse,
            Map<String, dynamic>
          >(selectedApplications, (value) => value.toMap()),
      'selectedNamespaces':
          pulumi.Input.mapInputValue<NamespacesResponse, Map<String, dynamic>>(
            selectedNamespaces,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allNamespaces: pulumi.decodeInput(
        map['allNamespaces'],
        pulumi.decodeBool,
      ),
      encryptionKey: pulumi.decodeObjectInput(
        map['encryptionKey'],
        EncryptionKeyResponse.fromMap,
      ),
      includeSecrets: pulumi.decodeInput(
        map['includeSecrets'],
        pulumi.decodeBool,
      ),
      includeVolumeData: pulumi.decodeInput(
        map['includeVolumeData'],
        pulumi.decodeBool,
      ),
      selectedApplications: pulumi.decodeObjectInput(
        map['selectedApplications'],
        NamespacedNamesResponse.fromMap,
      ),
      selectedNamespaces: pulumi.decodeObjectInput(
        map['selectedNamespaces'],
        NamespacesResponse.fromMap,
      ),
    );
  }
}
