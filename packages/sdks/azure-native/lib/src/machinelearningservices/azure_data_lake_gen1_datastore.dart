import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_key_datastore_credentials.dart';
import 'certificate_datastore_credentials.dart';
import 'none_datastore_credentials.dart';
import 'sas_datastore_credentials.dart';
import 'service_principal_datastore_credentials.dart';

/// Azure Data Lake Gen1 datastore configuration.
class AzureDataLakeGen1Datastore {
  /// [Required] Account credentials.
  final pulumi.Input<dynamic> credentials;

  /// Enum to determine the datastore contents type.
  /// Expected value is 'AzureDataLakeGen1'.
  final pulumi.Input<String> datastoreType;

  /// The asset description text.
  final pulumi.Input<String?>? description;

  /// The asset property dictionary.
  final pulumi.Input<Map<String, String>?>? properties;

  /// Azure Resource Group name
  final pulumi.Input<String?>? resourceGroup;

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<dynamic>? serviceDataAccessAuthIdentity;

  /// [Required] Azure Data Lake store name.
  final pulumi.Input<String> storeName;

  /// Azure Subscription Id
  final pulumi.Input<String?>? subscriptionId;

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AzureDataLakeGen1Datastore].
  /// [credentials] [Required] Account credentials.
  /// [datastoreType] Enum to determine the datastore contents type.
  /// [description] The asset description text.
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
    this.properties,
    this.resourceGroup,
    pulumi.Input<dynamic>? serviceDataAccessAuthIdentity,
    required this.storeName,
    this.subscriptionId,
    this.tags,
  }) : serviceDataAccessAuthIdentity =
           serviceDataAccessAuthIdentity ?? pulumi.Input.fromValue('None');

  /// Typed view of [credentials].
  pulumi.Output<AzureDataLakeGen1DatastoreCredentialsUnion>
  get credentialsValue =>
      pulumi.decodeUnionInput<AzureDataLakeGen1DatastoreCredentialsUnion>(
        credentials,
        AzureDataLakeGen1DatastoreCredentialsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials': credentials,
      'datastoreType': datastoreType,
      'description': ?description,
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
        (value) => value,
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
sealed class AzureDataLakeGen1DatastoreCredentialsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AzureDataLakeGen1DatastoreCredentialsUnion item => item,
    AccountKeyDatastoreCredentials item =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
        item,
      ),
    CertificateDatastoreCredentials item =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsCertificateDatastoreCredentials(
        item,
      ),
    NoneDatastoreCredentials item =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsNoneDatastoreCredentials(
        item,
      ),
    SasDatastoreCredentials item =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsSasDatastoreCredentials(item),
    ServicePrincipalDatastoreCredentials item =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AzureDataLakeGen1DatastoreCredentialsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AzureDataLakeGen1DatastoreCredentialsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['credentialsType']) {
    'AccountKey' =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
        AccountKeyDatastoreCredentials.fromMap(map),
      ),
    'Certificate' =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsCertificateDatastoreCredentials(
        CertificateDatastoreCredentials.fromMap(map),
      ),
    'None' =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsNoneDatastoreCredentials(
        NoneDatastoreCredentials.fromMap(map),
      ),
    'Sas' =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsSasDatastoreCredentials(
        SasDatastoreCredentials.fromMap(map),
      ),
    'ServicePrincipal' =>
      AzureDataLakeGen1DatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
        ServicePrincipalDatastoreCredentials.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AzureDataLakeGen1DatastoreCredentialsUnion discriminator',
    ),
  };
}

final class const AzureDataLakeGen1DatastoreCredentialsUnionAsAccountKeyDatastoreCredentials(
  final AccountKeyDatastoreCredentials value,
) extends AzureDataLakeGen1DatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'AccountKey',
    ...value.toMap(),
  };
}

final class const AzureDataLakeGen1DatastoreCredentialsUnionAsCertificateDatastoreCredentials(
  final CertificateDatastoreCredentials value,
) extends AzureDataLakeGen1DatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'Certificate',
    ...value.toMap(),
  };
}

final class const AzureDataLakeGen1DatastoreCredentialsUnionAsNoneDatastoreCredentials(
  final NoneDatastoreCredentials value,
) extends AzureDataLakeGen1DatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'None', ...value.toMap()};
}

final class const AzureDataLakeGen1DatastoreCredentialsUnionAsSasDatastoreCredentials(
  final SasDatastoreCredentials value,
) extends AzureDataLakeGen1DatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {'credentialsType': 'Sas', ...value.toMap()};
}

final class const AzureDataLakeGen1DatastoreCredentialsUnionAsServicePrincipalDatastoreCredentials(
  final ServicePrincipalDatastoreCredentials value,
) extends AzureDataLakeGen1DatastoreCredentialsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'credentialsType': 'ServicePrincipal',
    ...value.toMap(),
  };
}
