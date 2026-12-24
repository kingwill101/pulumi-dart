// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_namespace_public_endpoint_params_chat_completions_endpoint.dart';
import 'ai_search_namespace_public_endpoint_params_mcp.dart';
import 'ai_search_namespace_public_endpoint_params_rate_limit.dart';
import 'ai_search_namespace_public_endpoint_params_search_endpoint.dart';

class const AiSearchNamespacePublicEndpointParams({
  final pulumi.Input<List<String>?>? authorizedHosts,
  final pulumi.Input<
    AiSearchNamespacePublicEndpointParamsChatCompletionsEndpoint?
  >?
  chatCompletionsEndpoint,

  /// Custom domain hostnames that alias this public endpoint. GET and create responses return the current set; on update (PUT) this field is only echoed back when supplied in the request body, otherwise it is null (omit it to leave domains unchanged).
  final pulumi.Input<List<String>?>? customDomains,

  /// When false, the instance is reachable only via a registered custom domain and the default \n\n.search.ai.cloudflare.com host returns 404. Requires at least one custom domain. Defaults to true. public*endpoint*params is replaced wholesale on update, so resend default*domain*enabled on every update to keep the default host off — omitting it resets to true.
  final pulumi.Input<bool?>? defaultDomainEnabled,
  final pulumi.Input<bool?>? enabled,

  /// Instance IDs exposed through the namespace public endpoint. Empty means nothing is searchable. Every ID must reference an existing instance in this namespace, and the list must stay within the account's multi-instance search limit.
  final pulumi.Input<List<String>?>? instancesAlloweds,
  final pulumi.Input<AiSearchNamespacePublicEndpointParamsMcp?>? mcp,
  final pulumi.Input<AiSearchNamespacePublicEndpointParamsRateLimit?>?
  rateLimit,
  final pulumi.Input<AiSearchNamespacePublicEndpointParamsSearchEndpoint?>?
  searchEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedHosts': ?authorizedHosts,
      'chatCompletionsEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchNamespacePublicEndpointParamsChatCompletionsEndpoint,
            Map<String, dynamic>
          >(chatCompletionsEndpoint, (value) => value.toMap()),
      'customDomains': ?customDomains,
      'defaultDomainEnabled': ?defaultDomainEnabled,
      'enabled': ?enabled,
      'instancesAlloweds': ?instancesAlloweds,
      'mcp':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchNamespacePublicEndpointParamsMcp,
            Map<String, dynamic>
          >(mcp, (value) => value.toMap()),
      'rateLimit':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchNamespacePublicEndpointParamsRateLimit,
            Map<String, dynamic>
          >(rateLimit, (value) => value.toMap()),
      'searchEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchNamespacePublicEndpointParamsSearchEndpoint,
            Map<String, dynamic>
          >(searchEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedHosts: pulumi.decodeOptionalInput(
        map['authorizedHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      chatCompletionsEndpoint: pulumi.decodeOptionalObjectInput(
        map['chatCompletionsEndpoint'],
        AiSearchNamespacePublicEndpointParamsChatCompletionsEndpoint.fromMap,
      ),
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultDomainEnabled: pulumi.decodeOptionalInput(
        map['defaultDomainEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      instancesAlloweds: pulumi.decodeOptionalInput(
        map['instancesAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mcp: pulumi.decodeOptionalObjectInput(
        map['mcp'],
        AiSearchNamespacePublicEndpointParamsMcp.fromMap,
      ),
      rateLimit: pulumi.decodeOptionalObjectInput(
        map['rateLimit'],
        AiSearchNamespacePublicEndpointParamsRateLimit.fromMap,
      ),
      searchEndpoint: pulumi.decodeOptionalObjectInput(
        map['searchEndpoint'],
        AiSearchNamespacePublicEndpointParamsSearchEndpoint.fromMap,
      ),
    );
  }
}
