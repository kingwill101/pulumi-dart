// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClientCredentialsResponse({
  /// The authority URL used for authentication.
  final pulumi.Input<String?>? authorityUrl,

  /// The content of the certificate used for authentication.
  final pulumi.Input<String?>? certificate,

  /// The Client ID/Application ID
  final pulumi.Input<String?>? clientId,

  /// The client secret.
  final pulumi.Input<String?>? clientSecret,

  /// Is it using certificate to authenticate. If false then use client secret.
  final pulumi.Input<bool?>? isCertAuth,

  /// Resource Group.
  final pulumi.Input<String?>? resourceGroup,

  /// The resource the service principal/app has access to.
  final pulumi.Input<String?>? resourceUri,

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity,

  /// Subscription ID.
  final pulumi.Input<String?>? subscriptionId,

  /// The ID of the tenant the service principal/app belongs to.
  final pulumi.Input<String?>? tenantId,

  /// The thumbprint of the certificate above.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorityUrl': ?authorityUrl,
      'certificate': ?certificate,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'isCertAuth': ?isCertAuth,
      'resourceGroup': ?resourceGroup,
      'resourceUri': ?resourceUri,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
      'thumbprint': ?thumbprint,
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
      isCertAuth: pulumi.decodeOptionalInput(
        map['isCertAuth'],
        pulumi.decodeBool,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeOptionalInput(
        map['resourceUri'],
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
    );
  }
}
