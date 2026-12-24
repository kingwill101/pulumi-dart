// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fanout_linked_notification_rule_dsts_configuration_response.dart';
import 'resource_provider_endpoint_response.dart';
import 'token_auth_configuration_response.dart';

class const FanoutLinkedNotificationRuleResponse({
  /// The actions.
  final pulumi.Input<List<String>?>? actions,

  /// The dsts configuration.
  final pulumi.Input<FanoutLinkedNotificationRuleDstsConfigurationResponse?>?
  dstsConfiguration,

  /// The endpoints.
  final pulumi.Input<List<ResourceProviderEndpointResponse>?>? endpoints,

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfigurationResponse?>? tokenAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FanoutLinkedNotificationRuleDstsConfigurationResponse,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderEndpointResponse>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderEndpointResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfigurationResponse,
            Map<String, dynamic>
          >(tokenAuthConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['dstsConfiguration'],
        FanoutLinkedNotificationRuleDstsConfigurationResponse.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceProviderEndpointResponse.fromMap,
        ),
      ),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfigurationResponse.fromMap,
      ),
    );
  }
}
