import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials.dart';
import 'certificate_datastore_credentials.dart';
import 'none_datastore_credentials.dart';
import 'sas_datastore_credentials.dart';
import 'service_principal_datastore_credentials.dart';

/// Azure File datastore configuration.
class AzureFileDatastore {
  /// [Required] Storage account name.
  final pulumi.Input<String> accountName;

  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'AzureFile'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Azure cloud endpoint for the storage account.
  final pulumi.Input<String?>? endpoint;

  /// [Required] The name of the Azure file share that the datastore points to.
  final pulumi.Input<String> fileShareName;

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

  /// Creates a new [AzureFileDatastore].
  /// [accountName] [Required] Storage account name.
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [endpoint] Azure cloud endpoint for the storage account.
  /// [fileShareName] [Required] The name of the Azure file share that the datastore points to.
  /// [properties] The asset property dictionary.
  /// [protocol] Protocol used to communicate with the storage account.
  /// [resourceGroup] Azure Resource Group name
  /// [serviceDataAccessAuthIdentity] Indicates which identity to use to authenticate service data access to customer's storage.
  /// [subscriptionId] Azure Subscription Id
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    required this.accountName,
    required this.credentials,
    required this.datastoreType,
    this.description,
    this.endpoint,
    required this.fileShareName,
    this.properties,
    this.protocol,
    this.resourceGroup,
    pulumi.Input<dynamic>? serviceDataAccessAuthIdentity,
    this.subscriptionId,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<AzureFileDatastoreCredentialsUnion> get credentialsValue =>
      pulumi.decodeUnionInput<AzureFileDatastoreCredentialsUnion>(
        credentials,
        AzureFileDatastoreCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'endpoint': ?endpoint,
      'fileShareName': fileShareName,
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
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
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
      fileShareName: pulumi.decodeInput(
        map['fileShareName'],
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
sealed class AzureFileDatastoreCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureFileDatastoreCredentialsUnion item => item,
    AccountKeyDatastoreCredentials item =>
      AzureFileDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(item),
    CertificateDatastoreCredentials item =>
      AzureFileDatastoreCredentialsUnionAsCertificateDatastoreCredentials(item),
    NoneDatastoreCredentials item =>
      AzureFileDatastoreCredentialsUnionAsNoneDatastoreCredentials(item),
    SasDatastoreCredentials item =>
      AzureFileDatastoreCredentialsUnionAsSasDatastoreCredentials(item),
    ServicePrincipalDatastoreCredentials item =>
      AzureFileDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureFileDatastoreCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureFileDatastoreCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      AzureFileDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
        AccountKeyDatastoreCredentials.fromMap(map),
      ),
    'Certificate' =>
      AzureFileDatastoreCredentialsUnionAsCertificateDatastoreCredentials(
        CertificateDatastoreCredentials.fromMap(map),
      ),
    'None' => AzureFileDatastoreCredentialsUnionAsNoneDatastoreCredentials(
      NoneDatastoreCredentials.fromMap(map),
    ),
    'Sas' => AzureFileDatastoreCredentialsUnionAsSasDatastoreCredentials(
      SasDatastoreCredentials.fromMap(map),
    ),
    'ServicePrincipal' =>
      AzureFileDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        ServicePrincipalDatastoreCredentials.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureFileDatastoreCredentialsUnion discriminator',
    ),
  };
}

final class const AzureFileDatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
  final AccountKeyDatastoreCredentials value,
) extends AzureFileDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const AzureFileDatastoreCredentialsUnionAsCertificateDatastoreCredentials(
  final CertificateDatastoreCredentials value,
) extends AzureFileDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const AzureFileDatastoreCredentialsUnionAsNoneDatastoreCredentials(
  final NoneDatastoreCredentials value,
) extends AzureFileDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const AzureFileDatastoreCredentialsUnionAsSasDatastoreCredentials(
  final SasDatastoreCredentials value,
) extends AzureFileDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const AzureFileDatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
  final ServicePrincipalDatastoreCredentials value,
) extends AzureFileDatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
