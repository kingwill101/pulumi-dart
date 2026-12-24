// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppAuthSettingsV2ActiveDirectoryV2({
  /// The list of allowed Applications for the Default Authorisation Policy.
  required final pulumi.Input<List<String>> allowedApplications,

  /// The list of Allowed Audiences that are be requested as part of Microsoft Sign-In authentication.
  required final pulumi.Input<List<String>> allowedAudiences,

  /// The list of allowed Group Names for the Default Authorisation Policy.
  required final pulumi.Input<List<String>> allowedGroups,

  /// The list of allowed Identities for the Default Authorisation Policy.
  required final pulumi.Input<List<String>> allowedIdentities,

  /// The OAuth 2.0 client ID that was created for the app used for authentication.
  required final pulumi.Input<String> clientId,

  /// The thumbprint of the certificate used for signing purposes.
  required final pulumi.Input<String> clientSecretCertificateThumbprint,

  /// The app setting name containing the OAuth 2.0 client secret that was created for the app used for authentication.
  required final pulumi.Input<String> clientSecretSettingName,

  /// The list of Allowed Client Applications in the JWT Claim.
  required final pulumi.Input<List<String>> jwtAllowedClientApplications,

  /// The list of Allowed Groups in the JWT Claim.
  required final pulumi.Input<List<String>> jwtAllowedGroups,

  /// A map of key-value pairs sent to the Authorisation Endpoint when a user logs in.
  required final pulumi.Input<Map<String, String>> loginParameters,

  /// The Azure Tenant Endpoint for the Authenticating Tenant. e.g. `https://login.microsoftonline.com/{tenant-guid}/v2.0/`
  required final pulumi.Input<String> tenantAuthEndpoint,

  /// Is the www-authenticate provider omitted from the request?
  required final pulumi.Input<bool> wwwAuthenticationDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedApplications': allowedApplications,
      'allowedAudiences': allowedAudiences,
      'allowedGroups': allowedGroups,
      'allowedIdentities': allowedIdentities,
      'clientId': clientId,
      'clientSecretCertificateThumbprint': clientSecretCertificateThumbprint,
      'clientSecretSettingName': clientSecretSettingName,
      'jwtAllowedClientApplications': jwtAllowedClientApplications,
      'jwtAllowedGroups': jwtAllowedGroups,
      'loginParameters': loginParameters,
      'tenantAuthEndpoint': tenantAuthEndpoint,
      'wwwAuthenticationDisabled': wwwAuthenticationDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedApplications: pulumi.decodeInput(
        map['allowedApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedAudiences: pulumi.decodeInput(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedGroups: pulumi.decodeInput(
        map['allowedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedIdentities: pulumi.decodeInput(
        map['allowedIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecretCertificateThumbprint: pulumi.decodeInput(
        map['clientSecretCertificateThumbprint'],
        pulumi.decodeString,
      ),
      clientSecretSettingName: pulumi.decodeInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      jwtAllowedClientApplications: pulumi.decodeInput(
        map['jwtAllowedClientApplications'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jwtAllowedGroups: pulumi.decodeInput(
        map['jwtAllowedGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loginParameters: pulumi.decodeInput(
        map['loginParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantAuthEndpoint: pulumi.decodeInput(
        map['tenantAuthEndpoint'],
        pulumi.decodeString,
      ),
      wwwAuthenticationDisabled: pulumi.decodeInput(
        map['wwwAuthenticationDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
