// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_config_response.dart';
import 'encryption_identity_response.dart';
import 'firewall_rule_response.dart';
import 'trusted_id_provider_response.dart';
import 'virtual_network_rule_response.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The unique identifier associated with this Data Lake Store account.
  final String? accountId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The account creation time.
  final String? creationTime,

  /// The commitment tier in use for the current month.
  final String? currentTier,

  /// The default owner group for all new folders and files created in the Data Lake Store account.
  final String? defaultGroup,

  /// The Key Vault encryption configuration.
  final EncryptionConfigResponse? encryptionConfig,

  /// The current state of encryption provisioning for this Data Lake Store account.
  final String? encryptionProvisioningState,

  /// The current state of encryption for this Data Lake Store account.
  final String? encryptionState,

  /// The full CName endpoint for this account.
  final String? endpoint,

  /// The current state of allowing or disallowing IPs originating within Azure through the firewall. If the firewall is disabled, this is not enforced.
  final String? firewallAllowAzureIps,

  /// The list of firewall rules associated with this Data Lake Store account.
  final List<FirewallRuleResponse>? firewallRules,

  /// The current state of the IP address firewall for this Data Lake Store account.
  final String? firewallState,

  /// The resource identifier.
  final String? id,

  /// The Key Vault encryption identity, if any.
  final EncryptionIdentityResponse? identity,

  /// The account last modified time.
  final String? lastModifiedTime,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The commitment tier to use for next month.
  final String? newTier,

  /// The provisioning status of the Data Lake Store account.
  final String? provisioningState,

  /// The state of the Data Lake Store account.
  final String? state,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The current state of the trusted identity provider feature for this Data Lake Store account.
  final String? trustedIdProviderState,

  /// The list of trusted identity providers associated with this Data Lake Store account.
  final List<TrustedIdProviderResponse>? trustedIdProviders,

  /// The resource type.
  final String? type,

  /// The list of virtual network rules associated with this Data Lake Store account.
  final List<VirtualNetworkRuleResponse>? virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'azureApiVersion': ?azureApiVersion,
      'creationTime': ?creationTime,
      'currentTier': ?currentTier,
      'defaultGroup': ?defaultGroup,
      'encryptionConfig': ?encryptionConfig?.toMap(),
      'encryptionProvisioningState': ?encryptionProvisioningState,
      'encryptionState': ?encryptionState,
      'endpoint': ?endpoint,
      'firewallAllowAzureIps': ?firewallAllowAzureIps,
      'firewallRules': ?switch (firewallRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<FirewallRuleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'firewallState': ?firewallState,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'name': ?name,
      'newTier': ?newTier,
      'provisioningState': ?provisioningState,
      'state': ?state,
      'tags': ?tags,
      'trustedIdProviderState': ?trustedIdProviderState,
      'trustedIdProviders': ?switch (trustedIdProviders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TrustedIdProviderResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'virtualNetworkRules': ?switch (virtualNetworkRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            VirtualNetworkRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      currentTier: pulumi.decodeOptional(
        map['currentTier'],
        pulumi.decodeString,
      ),
      defaultGroup: pulumi.decodeOptional(
        map['defaultGroup'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeNullableObject(
        map['encryptionConfig'],
        EncryptionConfigResponse.fromMap,
      ),
      encryptionProvisioningState: pulumi.decodeOptional(
        map['encryptionProvisioningState'],
        pulumi.decodeString,
      ),
      encryptionState: pulumi.decodeOptional(
        map['encryptionState'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      firewallAllowAzureIps: pulumi.decodeOptional(
        map['firewallAllowAzureIps'],
        pulumi.decodeString,
      ),
      firewallRules: pulumi.decodeOptional(
        map['firewallRules'],
        (value) => pulumi.decodeObjectList(value, FirewallRuleResponse.fromMap),
      ),
      firewallState: pulumi.decodeOptional(
        map['firewallState'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        EncryptionIdentityResponse.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      newTier: pulumi.decodeOptional(map['newTier'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedIdProviderState: pulumi.decodeOptional(
        map['trustedIdProviderState'],
        pulumi.decodeString,
      ),
      trustedIdProviders: pulumi.decodeOptional(
        map['trustedIdProviders'],
        (value) =>
            pulumi.decodeObjectList(value, TrustedIdProviderResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkRules: pulumi.decodeOptional(
        map['virtualNetworkRules'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNetworkRuleResponse.fromMap),
      ),
    );
  }
}
