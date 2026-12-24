import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials.dart';
import 'certificate_datastore_credentials.dart';
import 'lake_house_artifact.dart';
import 'none_datastore_credentials.dart';
import 'sas_datastore_credentials.dart';
import 'service_principal_datastore_credentials.dart';

/// OneLake (Trident) datastore configuration.
class OneLakeDatastore {
  /// [Required] OneLake artifact backing the datastore.
  final pulumi.Input<LakeHouseArtifact> artifact;

  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'OneLake'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// OneLake endpoint to use for the datastore.
  final pulumi.Input<String?>? endpoint;

  /// [Required] OneLake workspace name.
  final pulumi.Input<String> oneLakeWorkspaceName;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<dynamic>? serviceDataAccessAuthIdentity;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [OneLakeDatastore].
  /// [artifact] [Required] OneLake artifact backing the datastore.
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [endpoint] OneLake endpoint to use for the datastore.
  /// [oneLakeWorkspaceName] [Required] OneLake workspace name.
  /// [properties] The asset property dictionary.
  /// [serviceDataAccessAuthIdentity] Indicates which identity to use to authenticate service data access to customer's storage.
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    required this.artifact,
    required this.credentials,
    required this.datastoreType,
    this.description,
    this.endpoint,
    required this.oneLakeWorkspaceName,
    this.properties,
    pulumi.Input<dynamic>? serviceDataAccessAuthIdentity,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<OneLakeDatastoreCredentialsUnion> get credentialsValue =>
      pulumi.decodeUnionInput<OneLakeDatastoreCredentialsUnion>(
        credentials,
        OneLakeDatastoreCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifact':
          pulumi.Input.mapInputValue<LakeHouseArtifact, Map<String, dynamic>>(
            artifact,
            (value) => value.toMap(),
          ),
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'endpoint': ?endpoint,
      'oneLakeWorkspaceName': oneLakeWorkspaceName,
      'properties': ?properties,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifact: pulumi.decodeObjectInput(
        map['artifact'],
        LakeHouseArtifact.fromMap,
      ),
      credentials: pulumi.decodeInput(map['credentials'], (value) => value),
      datastoreType: pulumi.decodeInput(
        map['datastoreType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      oneLakeWorkspaceName: pulumi.decodeInput(
        map['oneLakeWorkspaceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceDataAccessAuthIdentity: pulumi.decodeOptionalInput(
        map['serviceDataAccessAuthIdentity'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'credentialsType' wire property.
sealed class OneLakeDatastoreCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OneLakeDatastoreCredentialsUnion item => item,
    AccountKeyDatastoreCredentials item =>
      OneLakeDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(item),
    CertificateDatastoreCredentials item =>
      OneLakeDatastoreCredentialsUnionAsCertificateDatastoreCredentials(item),
    NoneDatastoreCredentials item =>
      OneLakeDatastoreCredentialsUnionAsNoneDatastoreCredentials(item),
    SasDatastoreCredentials item =>
      OneLakeDatastoreCredentialsUnionAsSasDatastoreCredentials(item),
    ServicePrincipalDatastoreCredentials item =>
      OneLakeDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      OneLakeDatastoreCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OneLakeDatastoreCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      OneLakeDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
        AccountKeyDatastoreCredentials.fromMap(map),
      ),
    'Certificate' =>
      OneLakeDatastoreCredentialsUnionAsCertificateDatastoreCredentials(
        CertificateDatastoreCredentials.fromMap(map),
      ),
    'None' => OneLakeDatastoreCredentialsUnionAsNoneDatastoreCredentials(
      NoneDatastoreCredentials.fromMap(map),
    ),
    'Sas' => OneLakeDatastoreCredentialsUnionAsSasDatastoreCredentials(
      SasDatastoreCredentials.fromMap(map),
    ),
    'ServicePrincipal' =>
      OneLakeDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        ServicePrincipalDatastoreCredentials.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown OneLakeDatastoreCredentialsUnion discriminator',
    ),
  };
}

final class const OneLakeDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
  final AccountKeyDatastoreCredentials value,
) extends OneLakeDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const OneLakeDatastoreCredentialsUnionAsCertificateDatastoreCredentials(
  final CertificateDatastoreCredentials value,
) extends OneLakeDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const OneLakeDatastoreCredentialsUnionAsNoneDatastoreCredentials(
  final NoneDatastoreCredentials value,
) extends OneLakeDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const OneLakeDatastoreCredentialsUnionAsSasDatastoreCredentials(
  final SasDatastoreCredentials value,
) extends OneLakeDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const OneLakeDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
  final ServicePrincipalDatastoreCredentials value,
) extends OneLakeDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
