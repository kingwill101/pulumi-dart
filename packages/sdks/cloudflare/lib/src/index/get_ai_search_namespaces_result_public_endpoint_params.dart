// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_namespaces_result_public_endpoint_params_chat_completions_endpoint.dart';
import 'get_ai_search_namespaces_result_public_endpoint_params_mcp.dart';
import 'get_ai_search_namespaces_result_public_endpoint_params_rate_limit.dart';
import 'get_ai_search_namespaces_result_public_endpoint_params_search_endpoint.dart';

class const GetAiSearchNamespacesResultPublicEndpointParams({
  required final pulumi.Input<List<String>> authorizedHosts,
  required final pulumi.Input<
    GetAiSearchNamespacesResultPublicEndpointParamsChatCompletionsEndpoint
  >
  chatCompletionsEndpoint,

  /// Custom domain hostnames that alias this public endpoint. GET and create responses return the current set; on update (PUT) this field is only echoed back when supplied in the request body, otherwise it is null (omit it to leave domains unchanged).
  required final pulumi.Input<List<String>> customDomains,

  /// When false, the instance is reachable only via a registered custom domain and the default \n\n.search.ai.cloudflare.com host returns 404. Requires at least one custom domain. Defaults to true. public*endpoint*params is replaced wholesale on update, so resend default*domain*enabled on every update to keep the default host off — omitting it resets to true.
  required final pulumi.Input<bool> defaultDomainEnabled,
  required final pulumi.Input<bool> enabled,

  /// Instance IDs exposed through the namespace public endpoint. Empty means nothing is searchable. Every ID must reference an existing instance in this namespace, and the list must stay within the account's multi-instance search limit.
  required final pulumi.Input<List<String>> instancesAlloweds,
  required final pulumi.Input<
    GetAiSearchNamespacesResultPublicEndpointParamsMcp
  >
  mcp,
  required final pulumi.Input<
    GetAiSearchNamespacesResultPublicEndpointParamsRateLimit
  >
  rateLimit,
  required final pulumi.Input<
    GetAiSearchNamespacesResultPublicEndpointParamsSearchEndpoint
  >
  searchEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedHosts': authorizedHosts,
      'chatCompletionsEndpoint':
          pulumi.Input.mapInputValue<
            GetAiSearchNamespacesResultPublicEndpointParamsChatCompletionsEndpoint,
            Map<String, dynamic>
          >(chatCompletionsEndpoint, (value) => value.toMap()),
      'customDomains': customDomains,
      'defaultDomainEnabled': defaultDomainEnabled,
      'enabled': enabled,
      'instancesAlloweds': instancesAlloweds,
      'mcp':
          pulumi.Input.mapInputValue<
            GetAiSearchNamespacesResultPublicEndpointParamsMcp,
            Map<String, dynamic>
          >(mcp, (value) => value.toMap()),
      'rateLimit':
          pulumi.Input.mapInputValue<
            GetAiSearchNamespacesResultPublicEndpointParamsRateLimit,
            Map<String, dynamic>
          >(rateLimit, (value) => value.toMap()),
      'searchEndpoint':
          pulumi.Input.mapInputValue<
            GetAiSearchNamespacesResultPublicEndpointParamsSearchEndpoint,
            Map<String, dynamic>
          >(searchEndpoint, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedHosts: pulumi.decodeInput(
        map['authorizedHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      chatCompletionsEndpoint: pulumi.decodeObjectInput(
        map['chatCompletionsEndpoint'],
        GetAiSearchNamespacesResultPublicEndpointParamsChatCompletionsEndpoint
            .fromMap,
      ),
      customDomains: pulumi.decodeInput(
        map['customDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultDomainEnabled: pulumi.decodeInput(
        map['defaultDomainEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      instancesAlloweds: pulumi.decodeInput(
        map['instancesAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mcp: pulumi.decodeObjectInput(
        map['mcp'],
        GetAiSearchNamespacesResultPublicEndpointParamsMcp.fromMap,
      ),
      rateLimit: pulumi.decodeObjectInput(
        map['rateLimit'],
        GetAiSearchNamespacesResultPublicEndpointParamsRateLimit.fromMap,
      ),
      searchEndpoint: pulumi.decodeObjectInput(
        map['searchEndpoint'],
        GetAiSearchNamespacesResultPublicEndpointParamsSearchEndpoint.fromMap,
      ),
    );
  }
}
