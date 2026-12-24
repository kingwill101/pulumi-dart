// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_instance_public_endpoint_params_chat_completions_endpoint.dart';
import 'ai_search_instance_public_endpoint_params_mcp.dart';
import 'ai_search_instance_public_endpoint_params_rate_limit.dart';
import 'ai_search_instance_public_endpoint_params_search_endpoint.dart';

class const AiSearchInstancePublicEndpointParams({
  final pulumi.Input<List<String>?>? authorizedHosts,
  final pulumi.Input<
    AiSearchInstancePublicEndpointParamsChatCompletionsEndpoint?
  >?
  chatCompletionsEndpoint,

  /// Custom domain hostnames that alias this public endpoint. GET and create responses return the current set; on update (PUT) this field is only echoed back when supplied in the request body, otherwise it is null (omit it to leave domains unchanged).
  final pulumi.Input<List<String>?>? customDomains,

  /// When false, the instance is reachable only via a registered custom domain and the default \n\n.search.ai.cloudflare.com host returns 404. Requires at least one custom domain. Defaults to true. public*endpoint*params is replaced wholesale on update, so resend default*domain*enabled on every update to keep the default host off — omitting it resets to true.
  final pulumi.Input<bool?>? defaultDomainEnabled,
  final pulumi.Input<bool?>? enabled,
  final pulumi.Input<AiSearchInstancePublicEndpointParamsMcp?>? mcp,
  final pulumi.Input<AiSearchInstancePublicEndpointParamsRateLimit?>? rateLimit,
  final pulumi.Input<AiSearchInstancePublicEndpointParamsSearchEndpoint?>?
  searchEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedHosts': ?authorizedHosts,
      'chatCompletionsEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstancePublicEndpointParamsChatCompletionsEndpoint,
            Map<String, dynamic>
          >(chatCompletionsEndpoint, (value) => value.toMap()),
      'customDomains': ?customDomains,
      'defaultDomainEnabled': ?defaultDomainEnabled,
      'enabled': ?enabled,
      'mcp':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstancePublicEndpointParamsMcp,
            Map<String, dynamic>
          >(mcp, (value) => value.toMap()),
      'rateLimit':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstancePublicEndpointParamsRateLimit,
            Map<String, dynamic>
          >(rateLimit, (value) => value.toMap()),
      'searchEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstancePublicEndpointParamsSearchEndpoint,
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
        AiSearchInstancePublicEndpointParamsChatCompletionsEndpoint.fromMap,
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
      mcp: pulumi.decodeOptionalObjectInput(
        map['mcp'],
        AiSearchInstancePublicEndpointParamsMcp.fromMap,
      ),
      rateLimit: pulumi.decodeOptionalObjectInput(
        map['rateLimit'],
        AiSearchInstancePublicEndpointParamsRateLimit.fromMap,
      ),
      searchEndpoint: pulumi.decodeOptionalObjectInput(
        map['searchEndpoint'],
        AiSearchInstancePublicEndpointParamsSearchEndpoint.fromMap,
      ),
    );
  }
}
