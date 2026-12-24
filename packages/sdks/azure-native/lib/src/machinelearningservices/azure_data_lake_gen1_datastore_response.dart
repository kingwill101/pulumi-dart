import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials_response.dart';
import 'certificate_datastore_credentials_response.dart';
import 'none_datastore_credentials_response.dart';
import 'sas_datastore_credentials_response.dart';
import 'service_principal_datastore_credentials_response.dart';

/// Azure Data Lake Gen1 datastore configuration.
class AzureDataLakeGen1DatastoreResponse {
  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'AzureDataLakeGen1'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// Readonly property to indicate if datastore is the workspace default datastore
  final pulumi.Input<bool> isDefault;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Azure Resource Group name
  final pulumi.Input<String?>? resourceGroup;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity;

  /// [Required] Azure Data Lake store name.
  final pulumi.Input<String> storeName;

  /// Azure Subscription Id
  final pulumi.Input<String?>? subscriptionId;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AzureDataLakeGen1DatastoreResponse].
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
  /// [isDefault] Readonly property to indicate if datastore is the workspace default datastore
  /// [properties] The asset property dictionary.
  /// [resourceGroup] Azure Resource Group name
  /// [serviceDataAccessAuthIdentity] Indicates which identity to use to authenticate service data access to customer's storage.
  /// [storeName] [Required] Azure Data Lake store name.
  /// [subscriptionId] Azure Subscription Id
  /// [tags] Tag dictionary. Tags can be added, removed, and updated.
  new({
    required this.credentials,
    required this.datastoreType,
    this.description,
    required this.isDefault,
    this.properties,
    this.resourceGroup,
    pulumi.Input<String?>? serviceDataAccessAuthIdentity,
    required this.storeName,
    this.subscriptionId,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<AzureDataLakeGen1DatastoreResponseCredentialsUnion>
  get credentialsValue => pulumi
      .decodeUnionInput<AzureDataLakeGen1DatastoreResponseCredentialsUnion>(
        credentials,
        AzureDataLakeGen1DatastoreResponseCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
      'isDefault': isDefault,
      'properties': ?properties,
      'resourceGroup': ?resourceGroup,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'storeName': storeName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeInput(map['credentials'], (value) => value),
      datastoreType: pulumi.decodeInput(
        map['datastoreType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      isDefault: pulumi.decodeInput(map['isDefault'], pulumi.decodeBool),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      serviceDataAccessAuthIdentity: pulumi.decodeOptionalInput(
        map['serviceDataAccessAuthIdentity'],
        pulumi.decodeString,
      ),
      storeName: pulumi.decodeInput(map['storeName'], pulumi.decodeString),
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
sealed class AzureDataLakeGen1DatastoreResponseCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureDataLakeGen1DatastoreResponseCredentialsUnion item => item,
    AccountKeyDatastoreCredentialsResponse item =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        item,
      ),
    CertificateDatastoreCredentialsResponse item =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        item,
      ),
    NoneDatastoreCredentialsResponse item =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        item,
      ),
    SasDatastoreCredentialsResponse item =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        item,
      ),
    ServicePrincipalDatastoreCredentialsResponse item =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureDataLakeGen1DatastoreResponseCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureDataLakeGen1DatastoreResponseCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
        AccountKeyDatastoreCredentialsResponse.fromMap(map),
      ),
    'Certificate' =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
        CertificateDatastoreCredentialsResponse.fromMap(map),
      ),
    'None' =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
        NoneDatastoreCredentialsResponse.fromMap(map),
      ),
    'Sas' =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
        SasDatastoreCredentialsResponse.fromMap(map),
      ),
    'ServicePrincipal' =>
      AzureDataLakeGen1DatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
        ServicePrincipalDatastoreCredentialsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureDataLakeGen1DatastoreResponseCredentialsUnion discriminator',
    ),
  };
}

final class const AzureDataLakeGen1DatastoreResponseCredentialsUnionAsAccountKeyDatastoreCredentialsResponse(
  final AccountKeyDatastoreCredentialsResponse value,
) extends AzureDataLakeGen1DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const AzureDataLakeGen1DatastoreResponseCredentialsUnionAsCertificateDatastoreCredentialsResponse(
  final CertificateDatastoreCredentialsResponse value,
) extends AzureDataLakeGen1DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const AzureDataLakeGen1DatastoreResponseCredentialsUnionAsNoneDatastoreCredentialsResponse(
  final NoneDatastoreCredentialsResponse value,
) extends AzureDataLakeGen1DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const AzureDataLakeGen1DatastoreResponseCredentialsUnionAsSasDatastoreCredentialsResponse(
  final SasDatastoreCredentialsResponse value,
) extends AzureDataLakeGen1DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const AzureDataLakeGen1DatastoreResponseCredentialsUnionAsServicePrincipalDatastoreCredentialsResponse(
  final ServicePrincipalDatastoreCredentialsResponse value,
) extends AzureDataLakeGen1DatastoreResponseCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
