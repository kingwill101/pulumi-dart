// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_gateway_header_configuration.dart';
import 'application_gateway_url_configuration.dart';

/// Set of actions in the Rewrite Rule in Application Gateway.
class const ApplicationGatewayRewriteRuleActionSet({
  /// Request Header Actions in the Action Set.
  final pulumi.Input<List<ApplicationGatewayHeaderConfiguration>?>?
  requestHeaderConfigurations,

  /// Response Header Actions in the Action Set.
  final pulumi.Input<List<ApplicationGatewayHeaderConfiguration>?>?
  responseHeaderConfigurations,

  /// Url Configuration Action in the Action Set.
  final pulumi.Input<ApplicationGatewayUrlConfiguration?>? urlConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestHeaderConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHeaderConfiguration>,
            List<Map<String, dynamic>>
          >(
            requestHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHeaderConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseHeaderConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationGatewayHeaderConfiguration>,
            List<Map<String, dynamic>>
          >(
            responseHeaderConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationGatewayHeaderConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'urlConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationGatewayUrlConfiguration,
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
          ApplicationGatewayHeaderConfiguration.fromMap,
        ),
      ),
      responseHeaderConfigurations: pulumi.decodeOptionalInput(
        map['responseHeaderConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationGatewayHeaderConfiguration.fromMap,
        ),
      ),
      urlConfiguration: pulumi.decodeOptionalObjectInput(
        map['urlConfiguration'],
        ApplicationGatewayUrlConfiguration.fromMap,
      ),
    );
  }
}
