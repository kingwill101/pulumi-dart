// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_identity.dart';
import 'service_query_key.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// Specifies a list of inbound IPv4 or CIDRs that are allowed to access the Search Service. If the incoming IP request is from an IP address which is not included in the `allowedIps` it will be blocked by the Search Services firewall.
  ///
  /// &gt; **Note:** The `allowedIps` are only applied if the `publicNetworkAccessEnabled` field has been set to `true`, else all traffic over the public interface will be rejected, even if the `allowedIps` field has been defined. When the `publicNetworkAccessEnabled` field has been set to `false` the private endpoint connections are the only allowed access point to the Search Service.
  final pulumi.Input<List<String>?>? allowedIps,

  /// Specifies the response that the Search Service should return for requests that fail authentication. Possible values include `http401WithBearerChallenge` or `http403`.
  ///
  /// &gt; **Note:** `authenticationFailureMode` can only be configured when using `localAuthenticationEnabled` is set to `true` - which when set together specifies that both API Keys and AzureAD Authentication should be supported.
  final pulumi.Input<String?>? authenticationFailureMode,

  /// Describes whether the search service is compliant or not with respect to having non-customer encrypted resources. If a service has more than one non-customer encrypted resource and `Enforcement` is `enabled` then the service will be marked as `NonCompliant`. If all the resources are customer encrypted, then the service will be marked as `Compliant`.
  final pulumi.Input<String?>? customerManagedKeyEncryptionComplianceStatus,

  /// Specifies whether the Search Service should enforce that non-customer resources are encrypted. Defaults to `false`.
  final pulumi.Input<bool?>? customerManagedKeyEnforcementEnabled,

  /// The endpoint used to connect to this Search Service.
  final pulumi.Input<String?>? endpoint,

  /// Specifies the Hosting Mode, which allows for High Density partitions (that allow for up to 1000 indexes) should be supported. Possible values are `HighDensity` or `Default`. Defaults to `Default`. Changing this forces a new Search Service to be created.
  ///
  /// &gt; **Note:** `hostingMode` can only be configured when `sku` is set to `standard3`.
  final pulumi.Input<String?>? hostingMode,

  /// An `identity` block as defined below.
  final pulumi.Input<ServiceIdentity?>? identity,

  /// Specifies whether the Search Service allows authenticating using API Keys? Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// The Azure Region where the Search Service should exist. Changing this forces a new Search Service to be created.
  final pulumi.Input<String?>? location,

  /// The Name which should be used for this Search Service. Changing this forces a new Search Service to be created.
  final pulumi.Input<String?>? name,

  /// Whether to allow trusted Azure services to access a network restricted Search Service? Possible values are `None` and `AzureServices`. Defaults to `None`.
  final pulumi.Input<String?>? networkRuleBypassOption,

  /// Specifies the number of partitions which should be created. This field cannot be set when using a `free` sku ([see the Microsoft documentation](https://learn.microsoft.com/azure/search/search-sku-tier)). Possible values include `1`, `2`, `3`, `4`, `6`, or `12`. Defaults to `1`.
  ///
  /// &gt; **Note:** when `hostingMode` is set to `highDensity` the maximum number of partitions allowed is `3`.
  final pulumi.Input<int?>? partitionCount,

  /// The Primary Key used for Search Service Administration.
  final pulumi.Input<String?>? primaryKey,

  /// Specifies whether Public Network Access is allowed for this resource. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// A `queryKeys` block as defined below.
  final pulumi.Input<List<ServiceQueryKey>?>? queryKeys,

  /// Specifies the number of Replica's which should be created for this Search Service. This field cannot be set when using a `free` sku ([see the Microsoft documentation](https://learn.microsoft.com/azure/search/search-sku-tier)).
  final pulumi.Input<int?>? replicaCount,

  /// The name of the Resource Group where the Search Service should exist. Changing this forces a new Search Service to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Secondary Key used for Search Service Administration.
  final pulumi.Input<String?>? secondaryKey,

  /// Specifies the Semantic Search SKU which should be used for this Search Service. Possible values include `free` and `standard`.
  ///
  /// &gt; **Note:** The `semanticSearchSku` cannot be defined if your Search Services `sku` is set to `free`. The Semantic Search feature is only available in certain regions, please see the [product documentation](https://learn.microsoft.com/azure/search/semantic-search-overview#availability-and-pricing) for more information.
  final pulumi.Input<String?>? semanticSearchSku,

  /// The SKU which should be used for this Search Service. Possible values include `basic`, `free`, `standard`, `standard2`, `standard3`, `storageOptimizedL1` and `storageOptimizedL2`.
  ///
  /// &gt; **Note:** The `basic` and `free` SKUs provision the Search Service in a Shared Cluster - the `standard` SKUs use a Dedicated Cluster.
  ///
  /// &gt; **Note:** The SKUs `standard2`, `standard3`, `storageOptimizedL1` and `storageOptimizedL2` are only available by submitting a quota increase request to Microsoft. Please see the [product documentation](https://learn.microsoft.com/azure/azure-resource-manager/troubleshooting/error-resource-quota?tabs=azure-cli) on how to submit a quota increase request.
  ///
  /// &gt; **Note:** SKU upgrades between Basic and Standard (S1, S2, S3) tiers from a lower tier to a higher tier (e.g., Basic → S1, S1 → S2, S2 → S3) are supported without recreating the resource. And your region must support the higher tier. All other SKU changes (downgrades, changes from/to Free tier, or changes to/from Storage Optimized tiers) will force creation of a new Search Service.
  final pulumi.Input<String?>? sku,

  /// Specifies a mapping of tags which should be assigned to this Search Service.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedIps': ?allowedIps,
      'authenticationFailureMode': ?authenticationFailureMode,
      'customerManagedKeyEncryptionComplianceStatus':
          ?customerManagedKeyEncryptionComplianceStatus,
      'customerManagedKeyEnforcementEnabled':
          ?customerManagedKeyEnforcementEnabled,
      'endpoint': ?endpoint,
      'hostingMode': ?hostingMode,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'networkRuleBypassOption': ?networkRuleBypassOption,
      'partitionCount': ?partitionCount,
      'primaryKey': ?primaryKey,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'queryKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceQueryKey>,
            List<Map<String, dynamic>>
          >(
            queryKeys,
            (value) =>
                pulumi.Input.encodeList<ServiceQueryKey, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'replicaCount': ?replicaCount,
      'resourceGroupName': ?resourceGroupName,
      'secondaryKey': ?secondaryKey,
      'semanticSearchSku': ?semanticSearchSku,
      'sku': ?sku,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedIps: pulumi.decodeOptionalInput(
        map['allowedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticationFailureMode: pulumi.decodeOptionalInput(
        map['authenticationFailureMode'],
        pulumi.decodeString,
      ),
      customerManagedKeyEncryptionComplianceStatus: pulumi.decodeOptionalInput(
        map['customerManagedKeyEncryptionComplianceStatus'],
        pulumi.decodeString,
      ),
      customerManagedKeyEnforcementEnabled: pulumi.decodeOptionalInput(
        map['customerManagedKeyEnforcementEnabled'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      hostingMode: pulumi.decodeOptionalInput(
        map['hostingMode'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ServiceIdentity.fromMap,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkRuleBypassOption: pulumi.decodeOptionalInput(
        map['networkRuleBypassOption'],
        pulumi.decodeString,
      ),
      partitionCount: pulumi.decodeOptionalInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      queryKeys: pulumi.decodeOptionalInput(
        map['queryKeys'],
        (value) => pulumi.decodeObjectList(value, ServiceQueryKey.fromMap),
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      semanticSearchSku: pulumi.decodeOptionalInput(
        map['semanticSearchSku'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
