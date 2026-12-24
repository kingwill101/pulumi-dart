// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_customer_managed_key.dart';
import 'get_account_identity.dart';
import 'get_account_network_acl.dart';
import 'get_account_network_injection.dart';
import 'get_account_storage.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The ID of the search service.
  final String? customQuestionAnsweringSearchServiceId,

  /// The subdomain name used for Entra ID token-based authentication.
  final String? customSubdomainName,

  /// A `customerManagedKey` block as defined below.
  final List<GetAccountCustomerManagedKey>? customerManagedKeys,

  /// Whether dynamic throttling is enabled for this Cognitive Services Account.
  final bool? dynamicThrottlingEnabled,

  /// The endpoint of the Cognitive Services Account.
  final String? endpoint,

  /// List of FQDNs allowed for the Cognitive Services Account.
  final List<String>? fqdns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetAccountIdentity>? identities,

  /// The type of the Cognitive Services Account.
  final String? kind,

  /// Whether local authentication methods are enabled for the Cognitive Services Account.
  final bool? localAuthEnabled,

  /// The Azure location where the Cognitive Services Account exists.
  final String? location,

  /// The Microsoft Entra Application (client) ID.
  final String? metricsAdvisorAadClientId,

  /// The Microsoft Entra Tenant ID.
  final String? metricsAdvisorAadTenantId,

  /// The super user of Metrics Advisor.
  final String? metricsAdvisorSuperUserName,

  /// The website name of Metrics Advisor.
  final String? metricsAdvisorWebsiteName,
  final String? name,

  /// A `networkAcls` block as defined below.
  final List<GetAccountNetworkAcl>? networkAcls,

  /// A `networkInjection` block as defined below.
  final List<GetAccountNetworkInjection>? networkInjections,

  /// Whether outbound network access is restricted for the Cognitive Services Account.
  final bool? outboundNetworkAccessRestricted,

  /// The primary access key of the Cognitive Services Account.
  final String? primaryAccessKey,

  /// Whether project management is enabled.
  final bool? projectManagementEnabled,

  /// Whether public network access is allowed for the Cognitive Services Account.
  final bool? publicNetworkAccessEnabled,

  /// The link to the QNA runtime.
  final String? qnaRuntimeEndpoint,
  final String? resourceGroupName,

  /// The secondary access key of the Cognitive Services Account.
  final String? secondaryAccessKey,

  /// The SKU name of the Cognitive Services Account.
  final String? skuName,

  /// A `storage` block as defined below.
  final List<GetAccountStorage>? storages,

  /// A mapping of tags to assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customQuestionAnsweringSearchServiceId':
          ?customQuestionAnsweringSearchServiceId,
      'customSubdomainName': ?customSubdomainName,
      'customerManagedKeys': ?switch (customerManagedKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountCustomerManagedKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dynamicThrottlingEnabled': ?dynamicThrottlingEnabled,
      'endpoint': ?endpoint,
      'fqdns': ?fqdns,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'kind': ?kind,
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'metricsAdvisorAadClientId': ?metricsAdvisorAadClientId,
      'metricsAdvisorAadTenantId': ?metricsAdvisorAadTenantId,
      'metricsAdvisorSuperUserName': ?metricsAdvisorSuperUserName,
      'metricsAdvisorWebsiteName': ?metricsAdvisorWebsiteName,
      'name': ?name,
      'networkAcls': ?switch (networkAcls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountNetworkAcl, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'networkInjections': ?switch (networkInjections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountNetworkInjection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'outboundNetworkAccessRestricted': ?outboundNetworkAccessRestricted,
      'primaryAccessKey': ?primaryAccessKey,
      'projectManagementEnabled': ?projectManagementEnabled,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'qnaRuntimeEndpoint': ?qnaRuntimeEndpoint,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'skuName': ?skuName,
      'storages': ?switch (storages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountStorage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customQuestionAnsweringSearchServiceId: pulumi.decodeOptional(
        map['customQuestionAnsweringSearchServiceId'],
        pulumi.decodeString,
      ),
      customSubdomainName: pulumi.decodeOptional(
        map['customSubdomainName'],
        pulumi.decodeString,
      ),
      customerManagedKeys: pulumi.decodeOptional(
        map['customerManagedKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountCustomerManagedKey.fromMap,
        ),
      ),
      dynamicThrottlingEnabled: pulumi.decodeOptional(
        map['dynamicThrottlingEnabled'],
        pulumi.decodeBool,
      ),
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      fqdns: pulumi.decodeOptional(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetAccountIdentity.fromMap),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      localAuthEnabled: pulumi.decodeOptional(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metricsAdvisorAadClientId: pulumi.decodeOptional(
        map['metricsAdvisorAadClientId'],
        pulumi.decodeString,
      ),
      metricsAdvisorAadTenantId: pulumi.decodeOptional(
        map['metricsAdvisorAadTenantId'],
        pulumi.decodeString,
      ),
      metricsAdvisorSuperUserName: pulumi.decodeOptional(
        map['metricsAdvisorSuperUserName'],
        pulumi.decodeString,
      ),
      metricsAdvisorWebsiteName: pulumi.decodeOptional(
        map['metricsAdvisorWebsiteName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkAcls: pulumi.decodeOptional(
        map['networkAcls'],
        (value) => pulumi.decodeObjectList(value, GetAccountNetworkAcl.fromMap),
      ),
      networkInjections: pulumi.decodeOptional(
        map['networkInjections'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountNetworkInjection.fromMap),
      ),
      outboundNetworkAccessRestricted: pulumi.decodeOptional(
        map['outboundNetworkAccessRestricted'],
        pulumi.decodeBool,
      ),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      projectManagementEnabled: pulumi.decodeOptional(
        map['projectManagementEnabled'],
        pulumi.decodeBool,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      qnaRuntimeEndpoint: pulumi.decodeOptional(
        map['qnaRuntimeEndpoint'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      storages: pulumi.decodeOptional(
        map['storages'],
        (value) => pulumi.decodeObjectList(value, GetAccountStorage.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
