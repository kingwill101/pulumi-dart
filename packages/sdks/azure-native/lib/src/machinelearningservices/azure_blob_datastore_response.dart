import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials_response.dart';
import 'certificate_datastore_credentials_response.dart';
import 'none_datastore_credentials_response.dart';
import 'sas_datastore_credentials_response.dart';
import 'service_principal_datastore_credentials_response.dart';

/// Azure Blob datastore configuration.
class AzureBlobDatastoreResponse {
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

  /// Creates a new [AzureBlobDatastoreResponse].
  /// [accountName] Storage account name.
  /// [containerName] Storage account container name.
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [endpoint] Azure cloud endpoint for the storage account.
  /// [isDefault] Readonly property to indicate if datastore is the workspace default datastore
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
  pulumi.Output<AzureBlobDatastoreResponseCredentialsUnion>
  get credentialsValue =>
      pulumi.decodeUnionInput<AzureBlobDatastoreResponseCredentialsUnion>(
        credentials,
        AzureBlobDatastoreResponseCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'containerName': ?containerName,
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'endpoint': ?endpoint,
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
sealed class AzureBlobDatastoreResponseCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureBlobDatastoreResponseCredentialsUnion item => item,
    AccountKeyDatastoreCredentialsResponse item =>
      AzureBlobDatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        item,
      ),
    CertificateDatastoreCredentialsResponse item =>
      AzureBlobDatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        item,
      ),
    NoneDatastoreCredentialsResponse item =>
      AzureBlobDatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        item,
      ),
    SasDatastoreCredentialsResponse item =>
      AzureBlobDatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        item,
      ),
    ServicePrincipalDatastoreCredentialsResponse item =>
      AzureBlobDatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureBlobDatastoreResponseCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureBlobDatastoreResponseCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      AzureBlobDatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        AccountKeyDatastoreCredentialsResponse.fromMap(map),
      ),
    'Certificate' =>
      AzureBlobDatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        CertificateDatastoreCredentialsResponse.fromMap(map),
      ),
    'None' =>
      AzureBlobDatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        NoneDatastoreCredentialsResponse.fromMap(map),
      ),
    'Sas' =>
      AzureBlobDatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        SasDatastoreCredentialsResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      AzureBlobDatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        ServicePrincipalDatastoreCredentialsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureBlobDatastoreResponseCredentialsUnion discriminator',
    ),
  };
}

final class const AzureBlobDatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
  final AccountKeyDatastoreCredentialsResponse value,
) extends AzureBlobDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const AzureBlobDatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
  final CertificateDatastoreCredentialsResponse value,
) extends AzureBlobDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const AzureBlobDatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
  final NoneDatastoreCredentialsResponse value,
) extends AzureBlobDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const AzureBlobDatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
  final SasDatastoreCredentialsResponse value,
) extends AzureBlobDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const AzureBlobDatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
  final ServicePrincipalDatastoreCredentialsResponse value,
) extends AzureBlobDatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
