import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials.dart';
import 'certificate_datastore_credentials.dart';
import 'none_datastore_credentials.dart';
import 'sas_datastore_credentials.dart';
import 'service_principal_datastore_credentials.dart';

/// Azure Blob datastore configuration.
class AzureBlobDatastore {
  /// Storage account name.
  final pulumi.Input<String?>? accountName;

  /// Storage account container name.
  final pulumi.Input<String?>? containerName;

  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'AzureBlob'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Azure cloud endpoint for the storage account.
  final pulumi.Input<String?>? endpoint;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Protocol used to communicate with the storage account.
  final pulumi.Input<String?>? protocol;

  /// Azure Resource Group name
  final pulumi.Input<String?>? resourceGroup;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<dynamic>? serviceDataAccessAuthIdentity;

  /// Azure Subscription Id
  final pulumi.Input<String?>? subscriptionId;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AzureBlobDatastore].
  /// [accountName] Storage account name.
  /// [containerName] Storage account container name.
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [endpoint] Azure cloud endpoint for the storage account.
  /// [properties] The asset property dictionary.
  /// [protocol] Protocol used to communicate with the storage account.
  /// [resourceGroup] Azure Resource Group name
  /// [serviceDataAccessAuthIdentity] Indicates which identity to use to authenticate service data access to customer's storage.
  /// [subscriptionId] Azure Subscription Id
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    this.accountName,
    this.containerName,
    required this.credentials,
    required this.datastoreType,
    this.description,
    this.endpoint,
    this.properties,
    this.protocol,
    this.resourceGroup,
    pulumi.Input<dynamic>? serviceDataAccessAuthIdentity,
    this.subscriptionId,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<AzureBlobDatastoreCredentialsUnion> get credentialsValue =>
      pulumi.decodeUnionInput<AzureBlobDatastoreCredentialsUnion>(
        credentials,
        AzureBlobDatastoreCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'containerName': ?containerName,
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'endpoint': ?endpoint,
      'properties': ?properties,
      'protocol': ?protocol,
      'resourceGroup': ?resourceGroup,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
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
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      serviceDataAccessAuthIdentity: pulumi.decodeOptionalInput(
        map['serviceDataAccessAuthIdentity'],
        (value) => value,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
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
sealed class AzureBlobDatastoreCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBlobDatastoreCredentialsUnion item => item,
    AccountKeyDatastoreCredentials item =>
      AzureBlobDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(item),
    CertificateDatastoreCredentials item =>
      AzureBlobDatastoreCredentialsUnionAsCertificateDatastoreCredentials(item),
    NoneDatastoreCredentials item =>
      AzureBlobDatastoreCredentialsUnionAsNoneDatastoreCredentials(item),
    SasDatastoreCredentials item =>
      AzureBlobDatastoreCredentialsUnionAsSasDatastoreCredentials(item),
    ServicePrincipalDatastoreCredentials item =>
      AzureBlobDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureBlobDatastoreCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureBlobDatastoreCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      AzureBlobDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
        AccountKeyDatastoreCredentials.fromMap(map),
      ),
    'Certificate' =>
      AzureBlobDatastoreCredentialsUnionAsCertificateDatastoreCredentials(
        CertificateDatastoreCredentials.fromMap(map),
      ),
    'None' => AzureBlobDatastoreCredentialsUnionAsNoneDatastoreCredentials(
      NoneDatastoreCredentials.fromMap(map),
    ),
    'Sas' => AzureBlobDatastoreCredentialsUnionAsSasDatastoreCredentials(
      SasDatastoreCredentials.fromMap(map),
    ),
    'ServicePrincipal' =>
      AzureBlobDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        ServicePrincipalDatastoreCredentials.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureBlobDatastoreCredentialsUnion discriminator',
    ),
  };
}

final class const AzureBlobDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
  final AccountKeyDatastoreCredentials value,
) extends AzureBlobDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const AzureBlobDatastoreCredentialsUnionAsCertificateDatastoreCredentials(
  final CertificateDatastoreCredentials value,
) extends AzureBlobDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const AzureBlobDatastoreCredentialsUnionAsNoneDatastoreCredentials(
  final NoneDatastoreCredentials value,
) extends AzureBlobDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const AzureBlobDatastoreCredentialsUnionAsSasDatastoreCredentials(
  final SasDatastoreCredentials value,
) extends AzureBlobDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const AzureBlobDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
  final ServicePrincipalDatastoreCredentials value,
) extends AzureBlobDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
