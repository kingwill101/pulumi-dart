// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collection_override_deploymentmanager_v2beta.dart';
import 'credential_deploymentmanager_v2beta.dart';
import 'options_deploymentmanager_v2beta.dart';
import 'type_provider_label_entry_deploymentmanager_v2beta.dart';

/// {@template pulumi_deploymentmanager_v2beta_type_provider_deploymentmanager_v2beta_args_doc}
/// The set of arguments for TypeProvider.
/// {@endtemplate}
/// {@macro pulumi_deploymentmanager_v2beta_type_provider_deploymentmanager_v2beta_args_doc}
class const TypeProviderDeploymentmanagerV2betaArgs({
  /// Allows resource handling overrides for specific collections
  final pulumi.Input<List<CollectionOverrideDeploymentmanagerV2beta>?>?
  collectionOverrides,

  /// Credential used when interacting with this type.
  final pulumi.Input<CredentialDeploymentmanagerV2beta?>? credential,

  /// List of up to 2 custom certificate authority roots to use for TLS authentication when making calls on behalf of this type provider. If set, TLS authentication will exclusively use these roots instead of relying on publicly trusted certificate authorities when validating TLS certificate authenticity. The certificates must be in base64-encoded PEM format. The maximum size of each certificate must not exceed 10KB.
  final pulumi.Input<List<String>?>? customCertificateAuthorityRoots,

  /// An optional textual description of the resource; provided by the client when the resource is created.
  final pulumi.Input<String?>? description,

  /// Descriptor Url for the this type provider.
  final pulumi.Input<String?>? descriptorUrl,

  /// Map of One Platform labels; provided by the client when the resource is created or updated. Specifically: Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `[a-z]([-a-z0-9]*[a-z0-9])?` Label values must be between 0 and 63 characters long and must conform to the regular expression `([a-z]([-a-z0-9]*[a-z0-9])?)?`
  final pulumi.Input<List<TypeProviderLabelEntryDeploymentmanagerV2beta>?>?
  labels,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final pulumi.Input<String?>? name,

  /// Options to apply when handling any resources in this service.
  final pulumi.Input<OptionsDeploymentmanagerV2beta?>? options,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<CollectionOverrideDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            collectionOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  CollectionOverrideDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'credential':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(credential, (value) => value.toMap()),
      'customCertificateAuthorityRoots': ?customCertificateAuthorityRoots,
      'description': ?description,
      'descriptorUrl': ?descriptorUrl,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<TypeProviderLabelEntryDeploymentmanagerV2beta>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) =>
                pulumi.Input.encodeList<
                  TypeProviderLabelEntryDeploymentmanagerV2beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            OptionsDeploymentmanagerV2beta,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionOverrides: pulumi.decodeOptionalInput(
        map['collectionOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          CollectionOverrideDeploymentmanagerV2beta.fromMap,
        ),
      ),
      credential: pulumi.decodeOptionalObjectInput(
        map['credential'],
        CredentialDeploymentmanagerV2beta.fromMap,
      ),
      customCertificateAuthorityRoots: pulumi.decodeOptionalInput(
        map['customCertificateAuthorityRoots'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      descriptorUrl: pulumi.decodeOptionalInput(
        map['descriptorUrl'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(
          value,
          TypeProviderLabelEntryDeploymentmanagerV2beta.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        OptionsDeploymentmanagerV2beta.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
