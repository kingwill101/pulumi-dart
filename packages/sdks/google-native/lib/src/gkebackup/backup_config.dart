// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key.dart';
import 'namespaced_names.dart';
import 'namespaces.dart';

/// BackupConfig defines the configuration of Backups created via this BackupPlan.
class const BackupConfig({
  /// If True, include all namespaced resources
  final pulumi.Input<bool?>? allNamespaces,

  /// Optional. This defines a customer managed encryption key that will be used to encrypt the "config" portion (the Kubernetes resources) of Backups created via this plan. Default (empty): Config backup artifacts will not be encrypted.
  final pulumi.Input<EncryptionKey?>? encryptionKey,

  /// Optional. This flag specifies whether Kubernetes Secret resources should be included when they fall into the scope of Backups. Default: False
  final pulumi.Input<bool?>? includeSecrets,

  /// Optional. This flag specifies whether volume data should be backed up when PVCs are included in the scope of a Backup. Default: False
  final pulumi.Input<bool?>? includeVolumeData,

  /// If set, include just the resources referenced by the listed ProtectedApplications.
  final pulumi.Input<NamespacedNames?>? selectedApplications,

  /// If set, include just the resources in the listed namespaces.
  final pulumi.Input<Namespaces?>? selectedNamespaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allNamespaces': ?allNamespaces,
      'encryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionKey,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'includeSecrets': ?includeSecrets,
      'includeVolumeData': ?includeVolumeData,
      'selectedApplications':
          ?pulumi.Input.mapOptionalInputValue<
            NamespacedNames,
            Map<String, dynamic>
          >(selectedApplications, (value) => value.toMap()),
      'selectedNamespaces':
          ?pulumi.Input.mapOptionalInputValue<Namespaces, Map<String, dynamic>>(
            selectedNamespaces,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allNamespaces: pulumi.decodeOptionalInput(
        map['allNamespaces'],
        pulumi.decodeBool,
      ),
      encryptionKey: pulumi.decodeOptionalObjectInput(
        map['encryptionKey'],
        EncryptionKey.fromMap,
      ),
      includeSecrets: pulumi.decodeOptionalInput(
        map['includeSecrets'],
        pulumi.decodeBool,
      ),
      includeVolumeData: pulumi.decodeOptionalInput(
        map['includeVolumeData'],
        pulumi.decodeBool,
      ),
      selectedApplications: pulumi.decodeOptionalObjectInput(
        map['selectedApplications'],
        NamespacedNames.fromMap,
      ),
      selectedNamespaces: pulumi.decodeOptionalObjectInput(
        map['selectedNamespaces'],
        Namespaces.fromMap,
      ),
    );
  }
}
