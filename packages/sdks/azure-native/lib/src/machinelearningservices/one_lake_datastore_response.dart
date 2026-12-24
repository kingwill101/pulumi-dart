import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials_response.dart';
import 'certificate_datastore_credentials_response.dart';
import 'lake_house_artifact_response.dart';
import 'none_datastore_credentials_response.dart';
import 'sas_datastore_credentials_response.dart';
import 'service_principal_datastore_credentials_response.dart';

/// OneLake (Trident) datastore configuration.
class OneLakeDatastoreResponse {
  /// [Required] OneLake artifact backing the datastore.
  final pulumi.Input<LakeHouseArtifactResponse> artifact;

  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'OneLake'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// OneLake endpoint to use for the datastore.
  final pulumi.Input<String?>? endpoint;

  /// Readonly property to indicate if datastore is the workspace default datastore
  final pulumi.Input<bool> isDefault;

  /// [Required] OneLake workspace name.
  final pulumi.Input<String> oneLakeWorkspaceName;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [OneLakeDatastoreResponse].
  /// [artifact] [Required] OneLake artifact backing the datastore.
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [endpoint] OneLake endpoint to use for the datastore.
  /// [isDefault] Readonly property to indicate if datastore is the workspace default datastore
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
    required this.isDefault,
    required this.oneLakeWorkspaceName,
    this.properties,
    pulumi.Input<String?>? serviceDataAccessAuthIdentity,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<OneLakeDatastoreResponseCredentialsUnion>
  get credentialsValue =>
      pulumi.decodeUnionInput<OneLakeDatastoreResponseCredentialsUnion>(
        credentials,
        OneLakeDatastoreResponseCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifact':
          pulumi.Input.mapInputValue<
            LakeHouseArtifactResponse,
            Map<String, dynamic>
          >(artifact, (value) => value.toMap()),
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'endpoint': ?endpoint,
      'isDefault': isDefault,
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
        LakeHouseArtifactResponse.fromMap,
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
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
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
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'credentialsType' wire property.
sealed class OneLakeDatastoreResponseCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OneLakeDatastoreResponseCredentialsUnion item => item,
    AccountKeyDatastoreCredentialsResponse item =>
      OneLakeDatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        item,
      ),
    CertificateDatastoreCredentialsResponse item =>
      OneLakeDatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        item,
      ),
    NoneDatastoreCredentialsResponse item =>
      OneLakeDatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        item,
      ),
    SasDatastoreCredentialsResponse item =>
      OneLakeDatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        item,
      ),
    ServicePrincipalDatastoreCredentialsResponse item =>
      OneLakeDatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      OneLakeDatastoreResponseCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OneLakeDatastoreResponseCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      OneLakeDatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        AccountKeyDatastoreCredentialsResponse.fromMap(map),
      ),
    'Certificate' =>
      OneLakeDatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        CertificateDatastoreCredentialsResponse.fromMap(map),
      ),
    'None' =>
      OneLakeDatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        NoneDatastoreCredentialsResponse.fromMap(map),
      ),
    'Sas' =>
      OneLakeDatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        SasDatastoreCredentialsResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      OneLakeDatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        ServicePrincipalDatastoreCredentialsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown OneLakeDatastoreResponseCredentialsUnion discriminator',
    ),
  };
}

final class const OneLakeDatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
  final AccountKeyDatastoreCredentialsResponse value,
) extends OneLakeDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const OneLakeDatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
  final CertificateDatastoreCredentialsResponse value,
) extends OneLakeDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const OneLakeDatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
  final NoneDatastoreCredentialsResponse value,
) extends OneLakeDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const OneLakeDatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
  final SasDatastoreCredentialsResponse value,
) extends OneLakeDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const OneLakeDatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
  final ServicePrincipalDatastoreCredentialsResponse value,
) extends OneLakeDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
