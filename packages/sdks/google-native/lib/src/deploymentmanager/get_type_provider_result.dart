// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collection_override_response.dart';
import 'credential_response.dart';
import 'operation_response.dart';
import 'options_response.dart';
import 'type_provider_label_entry_response.dart';

/// Result data returned by getTypeProvider.
class const GetTypeProviderResult({
  /// Allows resource handling overrides for specific collections
  final List<CollectionOverrideResponse>? collectionOverrides,

  /// Credential used when interacting with this type.
  final CredentialResponse? credential,

  /// List of up to 2 custom certificate authority roots to use for TLS authentication when making calls on behalf of this type provider. If set, TLS authentication will exclusively use these roots instead of relying on publicly trusted certificate authorities when validating TLS certificate authenticity. The certificates must be in base64-encoded PEM format. The maximum size of each certificate must not exceed 10KB.
  final List<String>? customCertificateAuthorityRoots,

  /// An optional textual description of the resource; provided by the client when the resource is created.
  final String? description,

  /// Descriptor Url for the this type provider.
  final String? descriptorUrl,

  /// Creation timestamp in RFC3339 text format.
  final String? insertTime,

  /// Map of One Platform labels; provided by the client when the resource is created or updated. Specifically: Label keys must be between 1 and 63 characters long and must conform to the following regular expression: `[a-z]([-a-z0-9]*[a-z0-9])?` Label values must be between 0 and 63 characters long and must conform to the regular expression `([a-z]([-a-z0-9]*[a-z0-9])?)?`
  final List<TypeProviderLabelEntryResponse>? labels,

  /// Name of the resource; provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?` which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
  final String? name,

  /// The Operation that most recently ran, or is currently running, on this type provider.
  final OperationResponse? operation,

  /// Options to apply when handling any resources in this service.
  final OptionsResponse? options,

  /// Self link for the type provider.
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionOverrides': ?switch (collectionOverrides) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            CollectionOverrideResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'credential': ?credential?.toMap(),
      'customCertificateAuthorityRoots': ?customCertificateAuthorityRoots,
      'description': ?description,
      'descriptorUrl': ?descriptorUrl,
      'insertTime': ?insertTime,
      'labels': ?switch (labels) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TypeProviderLabelEntryResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'operation': ?operation?.toMap(),
      'options': ?options?.toMap(),
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionOverrides: pulumi.decodeOptional(
        map['collectionOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, CollectionOverrideResponse.fromMap),
      ),
      credential: pulumi.decodeNullableObject(
        map['credential'],
        CredentialResponse.fromMap,
      ),
      customCertificateAuthorityRoots: pulumi.decodeOptional(
        map['customCertificateAuthorityRoots'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      descriptorUrl: pulumi.decodeOptional(
        map['descriptorUrl'],
        pulumi.decodeString,
      ),
      insertTime: pulumi.decodeOptional(map['insertTime'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeObjectList(
          value,
          TypeProviderLabelEntryResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      operation: pulumi.decodeNullableObject(
        map['operation'],
        OperationResponse.fromMap,
      ),
      options: pulumi.decodeNullableObject(
        map['options'],
        OptionsResponse.fromMap,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
