import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials_response.dart';
import 'certificate_datastore_credentials_response.dart';
import 'none_datastore_credentials_response.dart';
import 'sas_datastore_credentials_response.dart';
import 'service_principal_datastore_credentials_response.dart';

/// Azure Data Lake Gen2 datastore configuration.
class AzureDataLakeGen2DatastoreResponse {
  /// [Required] Storage account name.
  final pulumi.Input<String> accountName;

  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'AzureDataLakeGen2'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Azure cloud endpoint for the storage account.
  final pulumi.Input<String?>? endpoint;

  /// [Required] The name of the Data Lake Gen2 filesystem.
  final pulumi.Input<String> filesystem;

  /// Readonly property to indicate if datastore is the workspace default datastore
  final pulumi.Input<bool> isDefault;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Protocol used to communicate with the storage account.
  final pulumi.Input<String?>? protocol;

  /// Azure Resource Group name
  final pulumi.Input<String?>? resourceGroup;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity;

  /// Azure Subscription Id
  final pulumi.Input<String?>? subscriptionId;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AzureDataLakeGen2DatastoreResponse].
  /// [accountName] [Required] Storage account name.
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [endpoint] Azure cloud endpoint for the storage account.
  /// [filesystem] [Required] The name of the Data Lake Gen2 filesystem.
  /// [isDefault] Readonly property to indicate if datastore is the workspace default datastore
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
    required this.filesystem,
    required this.isDefault,
    this.properties,
    this.protocol,
    this.resourceGroup,
    pulumi.Input<String?>? serviceDataAccessAuthIdentity,
    this.subscriptionId,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<AzureDataLakeGen2DatastoreResponseCredentialsUnion>
  get credentialsValue => pulumi
      .decodeUnionInput<AzureDataLakeGen2DatastoreResponseCredentialsUnion>(
        credentials,
        AzureDataLakeGen2DatastoreResponseCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'endpoint': ?endpoint,
      'filesystem': filesystem,
      'isDefault': isDefault,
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
      filesystem: pulumi.decodeInput(map['filesystem'], pulumi.decodeString),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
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
        pulumi.decodeString,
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
sealed class AzureDataLakeGen2DatastoreResponseCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureDataLakeGen2DatastoreResponseCredentialsUnion item => item,
    AccountKeyDatastoreCredentialsResponse item =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        item,
      ),
    CertificateDatastoreCredentialsResponse item =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        item,
      ),
    NoneDatastoreCredentialsResponse item =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        item,
      ),
    SasDatastoreCredentialsResponse item =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        item,
      ),
    ServicePrincipalDatastoreCredentialsResponse item =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureDataLakeGen2DatastoreResponseCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureDataLakeGen2DatastoreResponseCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        AccountKeyDatastoreCredentialsResponse.fromMap(map),
      ),
    'Certificate' =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        CertificateDatastoreCredentialsResponse.fromMap(map),
      ),
    'None' =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        NoneDatastoreCredentialsResponse.fromMap(map),
      ),
    'Sas' =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        SasDatastoreCredentialsResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      AzureDataLakeGen2DatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        ServicePrincipalDatastoreCredentialsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureDataLakeGen2DatastoreResponseCredentialsUnion discriminator',
    ),
  };
}

final class const AzureDataLakeGen2DatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
  final AccountKeyDatastoreCredentialsResponse value,
) extends AzureDataLakeGen2DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const AzureDataLakeGen2DatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
  final CertificateDatastoreCredentialsResponse value,
) extends AzureDataLakeGen2DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const AzureDataLakeGen2DatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
  final NoneDatastoreCredentialsResponse value,
) extends AzureDataLakeGen2DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const AzureDataLakeGen2DatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
  final SasDatastoreCredentialsResponse value,
) extends AzureDataLakeGen2DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const AzureDataLakeGen2DatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
  final ServicePrincipalDatastoreCredentialsResponse value,
) extends AzureDataLakeGen2DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
