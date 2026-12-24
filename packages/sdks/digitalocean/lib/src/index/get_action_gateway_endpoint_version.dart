// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_endpoint_version_network.dart';
import 'get_action_gateway_endpoint_version_policy.dart';

class const GetActionGatewayEndpointVersion({
  /// An actor ID to filter a `name` lookup by. Endpoints bound to a different actor are ignored.
  required final pulumi.Input<String> actorId,

  /// JSON object of options Gateway applies to the version, such as preloadTools or customInstructions
  required final pulumi.Input<String> config,

  /// The ID of the endpoint. Conflicts with `name`.
  required final pulumi.Input<String> id,

  /// VPC the version's tool calls are routed through
  required final pulumi.Input<List<GetActionGatewayEndpointVersionNetwork>>
  networks,

  /// Tools and toolbelts the head version enables, each pinned by the API as &lt;tool_slug&gt;@&lt;version&gt; or toolbelt:&lt;name&gt;@&lt;version&gt;. Empty when every tool is enabled.
  required final pulumi.Input<List<String>> pinnedTools,

  /// Tool permission policy. Omitting it asks before every call.
  required final pulumi.Input<List<GetActionGatewayEndpointVersionPolicy>>
  policies,

  /// Version number the head was promoted from, when it was created by a promotion rather than a publish
  required final pulumi.Input<int> promotedFromVersionNumber,

  /// Tools and toolbelts the version enables, each optionally pinned as &lt;tool_slug&gt;@&lt;version&gt; or toolbelt:&lt;name&gt;@&lt;version&gt;. Omit to enable every tool; set an empty list to enable none.
  required final pulumi.Input<List<String>> tools,

  /// Version number of the head version
  required final pulumi.Input<int> versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actorId': actorId,
      'config': config,
      'id': id,
      'networks':
          pulumi.Input.mapInputValue<
            List<GetActionGatewayEndpointVersionNetwork>,
            List<Map<String, dynamic>>
          >(
            networks,
            (value) =>
                pulumi.Input.encodeList<
                  GetActionGatewayEndpointVersionNetwork,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pinnedTools': pinnedTools,
      'policies':
          pulumi.Input.mapInputValue<
            List<GetActionGatewayEndpointVersionPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<
                  GetActionGatewayEndpointVersionPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'promotedFromVersionNumber': promotedFromVersionNumber,
      'tools': tools,
      'versionNumber': versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actorId: pulumi.decodeInput(map['actorId'], pulumi.decodeString),
      config: pulumi.decodeInput(map['config'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      networks: pulumi.decodeInput(
        map['networks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayEndpointVersionNetwork.fromMap,
        ),
      ),
      pinnedTools: pulumi.decodeInput(
        map['pinnedTools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayEndpointVersionPolicy.fromMap,
        ),
      ),
      promotedFromVersionNumber: pulumi.decodeInput(
        map['promotedFromVersionNumber'],
        pulumi.decodeInt,
      ),
      tools: pulumi.decodeInput(
        map['tools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionNumber: pulumi.decodeInput(map['versionNumber'], pulumi.decodeInt),
    );
  }
}
