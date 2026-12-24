// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_header_configuration_response.dart';
import 'application_gateway_url_configuration_response.dart';

/// Set of actions in the Rewrite Rule in Application Gateway.
class const ApplicationGatewayRewriteRuleActionSetResponse({
  /// Request Header Actions in the Action Set.
  final pulumi.Input<List<ApplicationGatewayHeaderConfigurationResponse>?>?
  requestHeaderConfigurations,

  /// Response Header Actions in the Action Set.
  final pulumi.Input<List<ApplicationGatewayHeaderConfigurationResponse>?>?
  responseHeaderConfigurations,

  /// Url Configuration Action in the Action Set.
  final pulumi.Input<ApplicationGatewayUrlConfigurationResponse?>?
  urlConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaderConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHeaderConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            requestHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHeaderConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaderConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHeaderConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            responseHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHeaderConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayUrlConfigurationResponse,
            Map<String, dynamic>
          >(urlConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestHeaderConfigurations: pulumi.decodeOptionalInput(
        map['requestHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHeaderConfigurationResponse.fromMap,
        ),
      ),
      responseHeaderConfigurations: pulumi.decodeOptionalInput(
        map['responseHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHeaderConfigurationResponse.fromMap,
        ),
      ),
      urlConfiguration: pulumi.decodeOptionalObjectInput(
        map['urlConfiguration'],
        ApplicationGatewayUrlConfigurationResponse.fromMap,
      ),
    );
  }
}
