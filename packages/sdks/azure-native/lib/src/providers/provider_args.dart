// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class ProviderArgs {
  /// Any additional Tenant IDs which should be used for authentication.
  final pulumi.Input<List<String>?>? auxiliaryTenantIds;

  /// The password associated with the Client Certificate. For use when authenticating as a Service Principal using a Client Certificate
  final pulumi.Input<String?>? clientCertificatePassword;

  /// The path to the Client Certificate associated with the Service Principal for use when authenticating as a Service Principal using a Client Certificate.
  final pulumi.Input<String?>? clientCertificatePath;

  /// The Client ID which should be used.
  final pulumi.Input<String?>? clientId;

  /// The Client Secret which should be used. For use When authenticating as a Service Principal using a Client Secret.
  final pulumi.Input<String?>? clientSecret;

  /// Determines whether or not instance discovery is performed when attempting to authenticate. Setting this to true will completely disable both instance discovery and authority validation. This functionality is intended for use in scenarios where the metadata endpoint cannot be reached, such as in private clouds or Azure Stack.
  final pulumi.Input<bool?>? disableInstanceDiscovery;

  /// This will disable the Pulumi Partner ID which is used if a custom `partnerId` isn't specified.
  final pulumi.Input<bool?>? disablePulumiPartnerId;

  /// The Cloud Environment which should be used. Possible values are public, usgovernment, and china. Defaults to public. Not used when metadataHost is specified or when ARM_METADATA_HOSTNAME is set.
  final pulumi.Input<String?>? environment;

  /// The location to use. ResourceGroups will consult this property for a default location, if one was not supplied explicitly when defining the resource.
  final pulumi.Input<String?>? location;

  /// The Hostname of the Azure Metadata Service.
  final pulumi.Input<String?>? metadataHost;

  /// The path to a custom endpoint for Managed Service Identity - in most circumstances this should be detected automatically.
  final pulumi.Input<String?>? msiEndpoint;

  /// Your cloud service or provider’s bearer token to exchange for an OIDC ID token.
  final pulumi.Input<String?>? oidcRequestToken;

  /// The URL to initiate the `oidcRequestToken` OIDC token exchange.
  final pulumi.Input<String?>? oidcRequestUrl;

  /// The OIDC token to exchange for an Azure token.
  final pulumi.Input<String?>? oidcToken;

  /// The path to a file containing an OIDC token to exchange for an Azure token.
  final pulumi.Input<String?>? oidcTokenFilePath;

  /// A GUID/UUID that is registered with Microsoft to facilitate partner resource usage attribution.
  final pulumi.Input<String?>? partnerId;

  /// The Subscription ID which should be used.
  final pulumi.Input<String?>? subscriptionId;

  /// The Tenant ID which should be used.
  final pulumi.Input<String?>? tenantId;

  /// Use the default credential chain of the Azure SDK (see https://learn.microsoft.com/en-us/azure/developer/go/sdk/authentication/credential-chains#defaultazurecredential-overview).
  final pulumi.Input<bool?>? useDefaultAzureCredential;

  /// Allow Managed Service Identity to be used for Authentication.
  final pulumi.Input<bool?>? useMsi;

  /// Allow OpenID Connect (OIDC) to be used for Authentication.
  final pulumi.Input<bool?>? useOidc;

  /// Creates a new [ProviderArgs].
  /// [auxiliaryTenantIds] Any additional Tenant IDs which should be used for authentication.
  /// [clientCertificatePassword] The password associated with the Client Certificate. For use when authenticating as a Service Principal using a Client Certificate
  /// [clientCertificatePath] The path to the Client Certificate associated with the Service Principal for use when authenticating as a Service Principal using a Client Certificate.
  /// [clientId] The Client ID which should be used.
  /// [clientSecret] The Client Secret which should be used. For use When authenticating as a Service Principal using a Client Secret.
  /// [disableInstanceDiscovery] Determines whether or not instance discovery is performed when attempting to authenticate. Setting this to true will completely disable both instance discovery and authority validation. This functionality is intended for use in scenarios where the metadata endpoint cannot be reached, such as in private clouds or Azure Stack.
  /// [disablePulumiPartnerId] This will disable the Pulumi Partner ID which is used if a custom `partnerId` isn't specified.
  /// [environment] The Cloud Environment which should be used. Possible values are public, usgovernment, and china. Defaults to public. Not used when metadataHost is specified or when ARM_METADATA_HOSTNAME is set.
  /// [location] The location to use. ResourceGroups will consult this property for a default location, if one was not supplied explicitly when defining the resource.
  /// [metadataHost] The Hostname of the Azure Metadata Service.
  /// [msiEndpoint] The path to a custom endpoint for Managed Service Identity - in most circumstances this should be detected automatically.
  /// [oidcRequestToken] Your cloud service or provider’s bearer token to exchange for an OIDC ID token.
  /// [oidcRequestUrl] The URL to initiate the `oidcRequestToken` OIDC token exchange.
  /// [oidcToken] The OIDC token to exchange for an Azure token.
  /// [oidcTokenFilePath] The path to a file containing an OIDC token to exchange for an Azure token.
  /// [partnerId] A GUID/UUID that is registered with Microsoft to facilitate partner resource usage attribution.
  /// [subscriptionId] The Subscription ID which should be used.
  /// [tenantId] The Tenant ID which should be used.
  /// [useDefaultAzureCredential] Use the default credential chain of the Azure SDK (see https://learn.microsoft.com/en-us/azure/developer/go/sdk/authentication/credential-chains#defaultazurecredential-overview).
  /// [useMsi] Allow Managed Service Identity to be used for Authentication.
  /// [useOidc] Allow OpenID Connect (OIDC) to be used for Authentication.
  new({
    this.auxiliaryTenantIds,
    this.clientCertificatePassword,
    this.clientCertificatePath,
    this.clientId,
    this.clientSecret,
    this.disableInstanceDiscovery,
    this.disablePulumiPartnerId,
    pulumi.Input<String?>? environment,
    this.location,
    this.metadataHost,
    this.msiEndpoint,
    this.oidcRequestToken,
    this.oidcRequestUrl,
    this.oidcToken,
    this.oidcTokenFilePath,
    this.partnerId,
    this.subscriptionId,
    this.tenantId,
    this.useDefaultAzureCredential,
    this.useMsi,
    this.useOidc,
  }) : environment = environment ?? pulumi.Input.fromValue('public');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryTenantIds': ?auxiliaryTenantIds,
      'clientCertificatePassword': ?clientCertificatePassword,
      'clientCertificatePath': ?clientCertificatePath,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'disableInstanceDiscovery': ?disableInstanceDiscovery,
      'disablePulumiPartnerId': ?disablePulumiPartnerId,
      'environment': ?environment,
      'location': ?location,
      'metadataHost': ?metadataHost,
      'msiEndpoint': ?msiEndpoint,
      'oidcRequestToken': ?oidcRequestToken,
      'oidcRequestUrl': ?oidcRequestUrl,
      'oidcToken': ?oidcToken,
      'oidcTokenFilePath': ?oidcTokenFilePath,
      'partnerId': ?partnerId,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
      'useDefaultAzureCredential': ?useDefaultAzureCredential,
      'useMsi': ?useMsi,
      'useOidc': ?useOidc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryTenantIds: pulumi.decodeOptionalInput(
        map['auxiliaryTenantIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientCertificatePassword: pulumi.decodeOptionalInput(
        map['clientCertificatePassword'],
        pulumi.decodeString,
      ),
      clientCertificatePath: pulumi.decodeOptionalInput(
        map['clientCertificatePath'],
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
      disableInstanceDiscovery: pulumi.decodeOptionalInput(
        map['disableInstanceDiscovery'],
        pulumi.decodeBool,
      ),
      disablePulumiPartnerId: pulumi.decodeOptionalInput(
        map['disablePulumiPartnerId'],
        pulumi.decodeBool,
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadataHost: pulumi.decodeOptionalInput(
        map['metadataHost'],
        pulumi.decodeString,
      ),
      msiEndpoint: pulumi.decodeOptionalInput(
        map['msiEndpoint'],
        pulumi.decodeString,
      ),
      oidcRequestToken: pulumi.decodeOptionalInput(
        map['oidcRequestToken'],
        pulumi.decodeString,
      ),
      oidcRequestUrl: pulumi.decodeOptionalInput(
        map['oidcRequestUrl'],
        pulumi.decodeString,
      ),
      oidcToken: pulumi.decodeOptionalInput(
        map['oidcToken'],
        pulumi.decodeString,
      ),
      oidcTokenFilePath: pulumi.decodeOptionalInput(
        map['oidcTokenFilePath'],
        pulumi.decodeString,
      ),
      partnerId: pulumi.decodeOptionalInput(
        map['partnerId'],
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
      useDefaultAzureCredential: pulumi.decodeOptionalInput(
        map['useDefaultAzureCredential'],
        pulumi.decodeBool,
      ),
      useMsi: pulumi.decodeOptionalInput(map['useMsi'], pulumi.decodeBool),
      useOidc: pulumi.decodeOptionalInput(map['useOidc'], pulumi.decodeBool),
    );
  }
}
