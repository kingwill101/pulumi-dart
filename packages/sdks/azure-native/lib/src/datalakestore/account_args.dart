// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_firewall_rule_with_account_parameters.dart';
import 'create_trusted_id_provider_with_account_parameters.dart';
import 'create_virtual_network_rule_with_account_parameters.dart';
import 'encryption_config.dart';
import 'encryption_identity.dart';
import 'encryption_state.dart';
import 'firewall_allow_azure_ips_state.dart';
import 'firewall_state.dart';
import 'tier_type.dart';
import 'trusted_id_provider_state.dart';

/// {@template pulumi_datalakestore_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_datalakestore_account_args_doc}
class const AccountArgs({
  /// The name of the Data Lake Store account.
  final pulumi.Input<String?>? accountName,

  /// The default owner group for all new folders and files created in the Data Lake Store account.
  final pulumi.Input<String?>? defaultGroup,

  /// The Key Vault encryption configuration.
  final pulumi.Input<EncryptionConfig?>? encryptionConfig,

  /// The current state of encryption for this Data Lake Store account.
  final pulumi.Input<EncryptionState?>? encryptionState,

  /// The current state of allowing or disallowing IPs originating within Azure through the firewall. If the firewall is disabled, this is not enforced.
  final pulumi.Input<FirewallAllowAzureIpsState?>? firewallAllowAzureIps,

  /// The list of firewall rules associated with this Data Lake Store account.
  final pulumi.Input<List<CreateFirewallRuleWithAccountParameters>?>?
  firewallRules,

  /// The current state of the IP address firewall for this Data Lake Store account.
  final pulumi.Input<FirewallState?>? firewallState,

  /// The Key Vault encryption identity, if any.
  final pulumi.Input<EncryptionIdentity?>? identity,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The commitment tier to use for next month.
  final pulumi.Input<TierType?>? newTier,

  /// The name of the Azure resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The current state of the trusted identity provider feature for this Data Lake Store account.
  final pulumi.Input<TrustedIdProviderState?>? trustedIdProviderState,

  /// The list of trusted identity providers associated with this Data Lake Store account.
  final pulumi.Input<List<CreateTrustedIdProviderWithAccountParameters>?>?
  trustedIdProviders,

  /// The list of virtual network rules associated with this Data Lake Store account.
  final pulumi.Input<List<CreateVirtualNetworkRuleWithAccountParameters>?>?
  virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'defaultGroup': ?defaultGroup,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'encryptionState':
          ?pulumi.Input.mapOptionalInputValue<EncryptionState, String>(
            encryptionState,
            (value) => value.wireValue,
          ),
      'firewallAllowAzureIps':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallAllowAzureIpsState,
            String
          >(firewallAllowAzureIps, (value) => value.wireValue),
      'firewallRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CreateFirewallRuleWithAccountParameters>,
            List<Map<String, dynamic>>
          >(
            firewallRules,
            (value) =>
                pulumi.Input.encodeList<
                  CreateFirewallRuleWithAccountParameters,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firewallState':
          ?pulumi.Input.mapOptionalInputValue<FirewallState, String>(
            firewallState,
            (value) => value.wireValue,
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'newTier': ?pulumi.Input.mapOptionalInputValue<TierType, String>(
        newTier,
        (value) => value.wireValue,
      ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'trustedIdProviderState':
          ?pulumi.Input.mapOptionalInputValue<TrustedIdProviderState, String>(
            trustedIdProviderState,
            (value) => value.wireValue,
          ),
      'trustedIdProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<CreateTrustedIdProviderWithAccountParameters>,
            List<Map<String, dynamic>>
          >(
            trustedIdProviders,
            (value) =>
                pulumi.Input.encodeList<
                  CreateTrustedIdProviderWithAccountParameters,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualNetworkRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CreateVirtualNetworkRuleWithAccountParameters>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkRules,
            (value) =>
                pulumi.Input.encodeList<
                  CreateVirtualNetworkRuleWithAccountParameters,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      defaultGroup: pulumi.decodeOptionalInput(
        map['defaultGroup'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfig.fromMap,
      ),
      encryptionState: pulumi.decodeEnumOptionalInput(
        map['encryptionState'],
        EncryptionState.fromValue,
      ),
      firewallAllowAzureIps: pulumi.decodeEnumOptionalInput(
        map['firewallAllowAzureIps'],
        FirewallAllowAzureIpsState.fromValue,
      ),
      firewallRules: pulumi.decodeOptionalInput(
        map['firewallRules'],
        (value) => pulumi.decodeObjectList(
          value,
          CreateFirewallRuleWithAccountParameters.fromMap,
        ),
      ),
      firewallState: pulumi.decodeEnumOptionalInput(
        map['firewallState'],
        FirewallState.fromValue,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EncryptionIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      newTier: pulumi.decodeEnumOptionalInput(
        map['newTier'],
        TierType.fromValue,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedIdProviderState: pulumi.decodeEnumOptionalInput(
        map['trustedIdProviderState'],
        TrustedIdProviderState.fromValue,
      ),
      trustedIdProviders: pulumi.decodeOptionalInput(
        map['trustedIdProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          CreateTrustedIdProviderWithAccountParameters.fromMap,
        ),
      ),
      virtualNetworkRules: pulumi.decodeOptionalInput(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          CreateVirtualNetworkRuleWithAccountParameters.fromMap,
        ),
      ),
    );
  }
}
