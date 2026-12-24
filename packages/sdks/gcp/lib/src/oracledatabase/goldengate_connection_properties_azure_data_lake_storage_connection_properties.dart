// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesAzureDataLakeStorageConnectionProperties({
  /// Sets the Azure storage account name.
  final pulumi.Input<String?>? account,

  /// Azure storage account key. This property is required when
  /// 'authentication_type' is set to 'SHARED_KEY'.
  final pulumi.Input<String?>? accountKeySecret,

  /// Authentication mechanism to access Azure Data Lake Storage.
  /// Possible values:
  /// SHARED_KEY
  /// SHARED_ACCESS_SIGNATURE
  /// AZURE_ACTIVE_DIRECTORY
  final pulumi.Input<String?>? authenticationType,

  /// The endpoint used for authentication with Microsoft Entra ID (formerly
  /// Azure Active Directory). Default value:
  /// https://login.microsoftonline.com
  final pulumi.Input<String?>? azureAuthorityHost,

  /// Azure tenant ID of the application. This property is required when
  /// 'authentication_type' is set to 'AZURE_ACTIVE_DIRECTORY'.
  final pulumi.Input<String?>? azureTenantId,

  /// Azure client ID of the application. This property is required when
  /// 'authentication_type' is set to 'AZURE_ACTIVE_DIRECTORY'.
  final pulumi.Input<String?>? clientId,

  /// Azure client secret (aka application password) for authentication.
  final pulumi.Input<String?>? clientSecret,

  /// Azure Storage service endpoint.
  /// e.g: https://test.blob.core.windows.net
  final pulumi.Input<String?>? endpoint,

  /// Credential that uses a shared access signature (SAS) to authenticate to
  /// an Azure Service.
  final pulumi.Input<String?>? sasTokenSecret,

  /// The technology type of AzureDataLakeStorageConnection.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'account': ?account,
      'accountKeySecret': ?accountKeySecret,
      'authenticationType': ?authenticationType,
      'azureAuthorityHost': ?azureAuthorityHost,
      'azureTenantId': ?azureTenantId,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'endpoint': ?endpoint,
      'sasTokenSecret': ?sasTokenSecret,
      'technologyType': ?technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      account: pulumi.decodeOptionalInput(map['account'], pulumi.decodeString),
      accountKeySecret: pulumi.decodeOptionalInput(
        map['accountKeySecret'],
        pulumi.decodeString,
      ),
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      azureAuthorityHost: pulumi.decodeOptionalInput(
        map['azureAuthorityHost'],
        pulumi.decodeString,
      ),
      azureTenantId: pulumi.decodeOptionalInput(
        map['azureTenantId'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      sasTokenSecret: pulumi.decodeOptionalInput(
        map['sasTokenSecret'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
