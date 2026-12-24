// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activated_resource_reference_response.dart';
import 'afd_route_cache_configuration_response.dart';
import 'resource_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getRoute.
class GetRouteResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The caching configuration for this route. To disable caching, do not provide a cacheConfiguration object.
  final AfdRouteCacheConfigurationResponse? cacheConfiguration;

  /// Domains referenced by this endpoint.
  final List<ActivatedResourceReferenceResponse>? customDomains;
  final String? deploymentStatus;

  /// Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
  final String? enabledState;

  /// The name of the endpoint which holds the route.
  final String? endpointName;

  /// Protocol this rule will use when forwarding traffic to backends.
  final String? forwardingProtocol;

  /// Whether to automatically redirect HTTP traffic to HTTPS traffic. Note that this is a easy way to set up this rule and it will be the first rule that gets executed.
  final String? httpsRedirect;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// whether this route will be linked to the default endpoint domain.
  final String? linkToDefaultDomain;

  /// The name of the resource
  final String? name;

  /// A reference to the origin group.
  final ResourceReferenceResponse? originGroup;

  /// A directory path on the origin that AzureFrontDoor can use to retrieve content from, e.g. contoso.cloudapp.net/originpath.
  final String? originPath;

  /// The route patterns of the rule.
  final List<String>? patternsToMatch;

  /// Provisioning status
  final String? provisioningState;

  /// rule sets referenced by this endpoint.
  final List<ResourceReferenceResponse>? ruleSets;

  /// List of supported protocols for this route.
  final List<String>? supportedProtocols;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetRouteResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [cacheConfiguration] The caching configuration for this route. To disable caching, do not provide a cacheConfiguration object.
  /// [customDomains] Domains referenced by this endpoint.
  /// [deploymentStatus] Optional.
  /// [enabledState] Whether to enable use of this rule. Permitted values are 'Enabled' or 'Disabled'
  /// [endpointName] The name of the endpoint which holds the route.
  /// [forwardingProtocol] Protocol this rule will use when forwarding traffic to backends.
  /// [httpsRedirect] Whether to automatically redirect HTTP traffic to HTTPS traffic. Note that this is a easy way to set up this rule and it will be the first rule that gets executed.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [linkToDefaultDomain] whether this route will be linked to the default endpoint domain.
  /// [name] The name of the resource
  /// [originGroup] A reference to the origin group.
  /// [originPath] A directory path on the origin that AzureFrontDoor can use to retrieve content from, e.g. contoso.cloudapp.net/originpath.
  /// [patternsToMatch] The route patterns of the rule.
  /// [provisioningState] Provisioning status
  /// [ruleSets] rule sets referenced by this endpoint.
  /// [supportedProtocols] List of supported protocols for this route.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.cacheConfiguration,
    this.customDomains,
    this.deploymentStatus,
    this.enabledState,
    this.endpointName,
    String? forwardingProtocol,
    String? httpsRedirect,
    this.id,
    String? linkToDefaultDomain,
    this.name,
    this.originGroup,
    this.originPath,
    this.patternsToMatch,
    this.provisioningState,
    this.ruleSets,
    this.supportedProtocols,
    this.systemData,
    this.type,
  }) : forwardingProtocol = forwardingProtocol ?? 'MatchRequest',
       httpsRedirect = httpsRedirect ?? 'Disabled',
       linkToDefaultDomain = linkToDefaultDomain ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cacheConfiguration': ?cacheConfiguration?.toMap(),
      'customDomains': ?switch (customDomains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ActivatedResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deploymentStatus': ?deploymentStatus,
      'enabledState': ?enabledState,
      'endpointName': ?endpointName,
      'forwardingProtocol': ?forwardingProtocol,
      'httpsRedirect': ?httpsRedirect,
      'id': ?id,
      'linkToDefaultDomain': ?linkToDefaultDomain,
      'name': ?name,
      'originGroup': ?originGroup?.toMap(),
      'originPath': ?originPath,
      'patternsToMatch': ?patternsToMatch,
      'provisioningState': ?provisioningState,
      'ruleSets': ?switch (ruleSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'supportedProtocols': ?supportedProtocols,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cacheConfiguration: pulumi.decodeNullableObject(
        map['cacheConfiguration'],
        AfdRouteCacheConfigurationResponse.fromMap,
      ),
      customDomains: pulumi.decodeOptional(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(
          value,
          ActivatedResourceReferenceResponse.fromMap,
        ),
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      enabledState: pulumi.decodeOptional(
        map['enabledState'],
        pulumi.decodeString,
      ),
      endpointName: pulumi.decodeOptional(
        map['endpointName'],
        pulumi.decodeString,
      ),
      forwardingProtocol: pulumi.decodeOptional(
        map['forwardingProtocol'],
        pulumi.decodeString,
      ),
      httpsRedirect: pulumi.decodeOptional(
        map['httpsRedirect'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkToDefaultDomain: pulumi.decodeOptional(
        map['linkToDefaultDomain'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      originGroup: pulumi.decodeNullableObject(
        map['originGroup'],
        ResourceReferenceResponse.fromMap,
      ),
      originPath: pulumi.decodeOptional(map['originPath'], pulumi.decodeString),
      patternsToMatch: pulumi.decodeOptional(
        map['patternsToMatch'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleSets: pulumi.decodeOptional(
        map['ruleSets'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      supportedProtocols: pulumi.decodeOptional(
        map['supportedProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
