// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_public_endpoint_params_chat_completions_endpoint.dart';
import 'get_ai_search_instances_result_public_endpoint_params_mcp.dart';
import 'get_ai_search_instances_result_public_endpoint_params_rate_limit.dart';
import 'get_ai_search_instances_result_public_endpoint_params_search_endpoint.dart';

class const GetAiSearchInstancesResultPublicEndpointParams({
  required final pulumi.Input<List<String>> authorizedHosts,
  required final pulumi.Input<
    GetAiSearchInstancesResultPublicEndpointParamsChatCompletionsEndpoint
  >
  chatCompletionsEndpoint,
  required final pulumi.Input<List<String>> customDomains,
  required final pulumi.Input<bool> defaultDomainEnabled,
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<GetAiSearchInstancesResultPublicEndpointParamsMcp>
  mcp,
  required final pulumi.Input<
    GetAiSearchInstancesResultPublicEndpointParamsRateLimit
  >
  rateLimit,
  required final pulumi.Input<
    GetAiSearchInstancesResultPublicEndpointParamsSearchEndpoint
  >
  searchEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedHosts': authorizedHosts,
      'chatCompletionsEndpoint':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultPublicEndpointParamsChatCompletionsEndpoint,
            Map<String, dynamic>
          >(chatCompletionsEndpoint, (value) => value.toMap()),
      'customDomains': customDomains,
      'defaultDomainEnabled': defaultDomainEnabled,
      'enabled': enabled,
      'mcp':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultPublicEndpointParamsMcp,
            Map<String, dynamic>
          >(mcp, (value) => value.toMap()),
      'rateLimit':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultPublicEndpointParamsRateLimit,
            Map<String, dynamic>
          >(rateLimit, (value) => value.toMap()),
      'searchEndpoint':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultPublicEndpointParamsSearchEndpoint,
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
        GetAiSearchInstancesResultPublicEndpointParamsChatCompletionsEndpoint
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
      mcp: pulumi.decodeObjectInput(
        map['mcp'],
        GetAiSearchInstancesResultPublicEndpointParamsMcp.fromMap,
      ),
      rateLimit: pulumi.decodeObjectInput(
        map['rateLimit'],
        GetAiSearchInstancesResultPublicEndpointParamsRateLimit.fromMap,
      ),
      searchEndpoint: pulumi.decodeObjectInput(
        map['searchEndpoint'],
        GetAiSearchInstancesResultPublicEndpointParamsSearchEndpoint.fromMap,
      ),
    );
  }
}
