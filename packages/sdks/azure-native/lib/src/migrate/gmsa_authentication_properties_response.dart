// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_secret_store_properties_response.dart';

/// Class for GMSA authentication details to configure Active Directory connectivity.
class const GmsaAuthenticationPropertiesResponse({
  /// Gets or sets the list of dns server that can resolve the Active Directory Domain Name/Address.
  final pulumi.Input<String?>? adDomainControllerDns,

  /// Gets or sets the FQDN of the Active Directory Domain. For e.g. 'contoso.local', 'fareast.corp.microsoft.com' etc.
  final pulumi.Input<String?>? adDomainFqdn,
  final pulumi.Input<KeyVaultSecretStorePropertiesResponse?>? akvProperties,

  /// Gets or sets the current state of GMSA configuration.
  required final pulumi.Input<String> configurationState,

  /// Gets or sets the password of the user specified by RestApi.Controllers.V2022_05_01_preview.Models.WorkloadDeployment.Gmsa.GmsaAuthenticationProperties.DomainAdminUsername.
  final pulumi.Input<String?>? domainAdminPassword,

  /// Gets or sets the name of the user having admin rights on the Active Directory Domain Controller.
  final pulumi.Input<String?>? domainAdminUsername,

  /// Gets or sets the address of the Active Directory Domain Controller running Domain Services.
  final pulumi.Input<String?>? domainControllerAddress,

  /// Gets or sets the name to be used for GMSA.
  final pulumi.Input<String?>? gmsaAccountName,

  /// Gets Cred Spec Name to be used.
  required final pulumi.Input<String> gmsaCredSpecName,

  /// Gets name of the secret where GMSA secret is stored in the KeyVault.
  required final pulumi.Input<String> gmsaSecretName,

  /// Gets or sets the password of the user specified by RestApi.Controllers.V2022_05_01_preview.Models.WorkloadDeployment.Gmsa.GmsaAuthenticationProperties.GmsaUsername.
  final pulumi.Input<String?>? gmsaUserPassword,

  /// Gets or sets username of the user having authorization to access GMSA on Active Directory.
  final pulumi.Input<String?>? gmsaUsername,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adDomainControllerDns': ?adDomainControllerDns,
      'adDomainFqdn': ?adDomainFqdn,
      'akvProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultSecretStorePropertiesResponse,
            Map<String, dynamic>
          >(akvProperties, (value) => value.toMap()),
      'configurationState': configurationState,
      'domainAdminPassword': ?domainAdminPassword,
      'domainAdminUsername': ?domainAdminUsername,
      'domainControllerAddress': ?domainControllerAddress,
      'gmsaAccountName': ?gmsaAccountName,
      'gmsaCredSpecName': gmsaCredSpecName,
      'gmsaSecretName': gmsaSecretName,
      'gmsaUserPassword': ?gmsaUserPassword,
      'gmsaUsername': ?gmsaUsername,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adDomainControllerDns: pulumi.decodeOptionalInput(
        map['adDomainControllerDns'],
        pulumi.decodeString,
      ),
      adDomainFqdn: pulumi.decodeOptionalInput(
        map['adDomainFqdn'],
        pulumi.decodeString,
      ),
      akvProperties: pulumi.decodeOptionalObjectInput(
        map['akvProperties'],
        KeyVaultSecretStorePropertiesResponse.fromMap,
      ),
      configurationState: pulumi.decodeInput(
        map['configurationState'],
        pulumi.decodeString,
      ),
      domainAdminPassword: pulumi.decodeOptionalInput(
        map['domainAdminPassword'],
        pulumi.decodeString,
      ),
      domainAdminUsername: pulumi.decodeOptionalInput(
        map['domainAdminUsername'],
        pulumi.decodeString,
      ),
      domainControllerAddress: pulumi.decodeOptionalInput(
        map['domainControllerAddress'],
        pulumi.decodeString,
      ),
      gmsaAccountName: pulumi.decodeOptionalInput(
        map['gmsaAccountName'],
        pulumi.decodeString,
      ),
      gmsaCredSpecName: pulumi.decodeInput(
        map['gmsaCredSpecName'],
        pulumi.decodeString,
      ),
      gmsaSecretName: pulumi.decodeInput(
        map['gmsaSecretName'],
        pulumi.decodeString,
      ),
      gmsaUserPassword: pulumi.decodeOptionalInput(
        map['gmsaUserPassword'],
        pulumi.decodeString,
      ),
      gmsaUsername: pulumi.decodeOptionalInput(
        map['gmsaUsername'],
        pulumi.decodeString,
      ),
    );
  }
}
