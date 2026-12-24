// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzurePostgreSqlSectionResponse({
  /// The authority URL used for authentication.
  final pulumi.Input<String?>? authorityUrl,

  /// The content of the certificate used for authentication.
  final pulumi.Input<String?>? certificate,

  /// The Client ID/Application ID
  final pulumi.Input<String?>? clientId,

  /// The client secret.
  final pulumi.Input<String?>? clientSecret,

  /// Sql Authentication type.
  final pulumi.Input<String?>? credentialType,

  /// The Azure SQL database name.
  final pulumi.Input<String?>? databaseName,

  /// Indicates SSL requirement of Azure Postgresql server.
  final pulumi.Input<bool?>? enableSsl,

  /// The server host endpoint.
  final pulumi.Input<String?>? endpoint,

  /// Is it using certificate to authenticate. If false then use client secret.
  final pulumi.Input<bool?>? isCertAuth,

  /// / The Azure SQL port number.
  final pulumi.Input<String?>? portNumber,

  /// Resource Group.
  final pulumi.Input<String?>? resourceGroup,

  /// The resource the service principal/app has access to.
  final pulumi.Input<String?>? resourceUri,

  /// The Azure SQL server name.
  final pulumi.Input<String?>? serverName,

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity,

  /// Subscription ID.
  final pulumi.Input<String?>? subscriptionId,

  /// The ID of the tenant the service principal/app belongs to.
  final pulumi.Input<String?>? tenantId,

  /// The thumbprint of the certificate above.
  final pulumi.Input<String?>? thumbprint,

  /// The Azure SQL user id.
  final pulumi.Input<String?>? userId,

  /// The Azure SQL user password.
  final pulumi.Input<String?>? userPassword,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorityUrl': ?authorityUrl,
      'certificate': ?certificate,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'credentialType': ?credentialType,
      'databaseName': ?databaseName,
      'enableSsl': ?enableSsl,
      'endpoint': ?endpoint,
      'isCertAuth': ?isCertAuth,
      'portNumber': ?portNumber,
      'resourceGroup': ?resourceGroup,
      'resourceUri': ?resourceUri,
      'serverName': ?serverName,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
      'thumbprint': ?thumbprint,
      'userId': ?userId,
      'userPassword': ?userPassword,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorityUrl: pulumi.decodeOptionalInput(
        map['authorityUrl'],
        pulumi.decodeString,
      ),
      certificate: pulumi.decodeOptionalInput(
        map['certificate'],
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
      credentialType: pulumi.decodeOptionalInput(
        map['credentialType'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      enableSsl: pulumi.decodeOptionalInput(
        map['enableSsl'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      isCertAuth: pulumi.decodeOptionalInput(
        map['isCertAuth'],
        pulumi.decodeBool,
      ),
      portNumber: pulumi.decodeOptionalInput(
        map['portNumber'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeOptionalInput(
        map['resourceUri'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeOptionalInput(
        map['serverName'],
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
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      userPassword: pulumi.decodeOptionalInput(
        map['userPassword'],
        pulumi.decodeString,
      ),
    );
  }
}
