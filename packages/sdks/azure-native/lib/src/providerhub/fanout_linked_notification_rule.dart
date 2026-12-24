// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fanout_linked_notification_rule_dsts_configuration.dart';
import 'resource_provider_endpoint.dart';
import 'token_auth_configuration.dart';

class const FanoutLinkedNotificationRule({
  /// The actions.
  final pulumi.Input<List<String>?>? actions,

  /// The dsts configuration.
  final pulumi.Input<FanoutLinkedNotificationRuleDstsConfiguration?>?
  dstsConfiguration,

  /// The endpoints.
  final pulumi.Input<List<ResourceProviderEndpoint>?>? endpoints,

  /// The token auth configuration.
  final pulumi.Input<TokenAuthConfiguration?>? tokenAuthConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'dstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FanoutLinkedNotificationRuleDstsConfiguration,
            Map<String, dynamic>
          >(dstsConfiguration, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceProviderEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceProviderEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokenAuthConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TokenAuthConfiguration,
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
        FanoutLinkedNotificationRuleDstsConfiguration.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceProviderEndpoint.fromMap),
      ),
      tokenAuthConfiguration: pulumi.decodeOptionalObjectInput(
        map['tokenAuthConfiguration'],
        TokenAuthConfiguration.fromMap,
      ),
    );
  }
}
