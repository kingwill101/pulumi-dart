// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_extensions_allow_list.dart';
import 'get_agent_extensions_block_list.dart';

class const GetAgent({
  /// A `extensionsAllowList` block as defined below.
  required final pulumi.Input<List<GetAgentExtensionsAllowList>>
  extensionsAllowLists,

  /// A `extensionsBlockList` block as defined below.
  required final pulumi.Input<List<GetAgentExtensionsBlockList>>
  extensionsBlockLists,

  /// Specifies whether the extension service is enabled or disabled.
  required final pulumi.Input<bool> extensionsEnabled,

  /// Specified whether the guest configuration service is enabled or disabled.
  required final pulumi.Input<bool> guestConfigurationEnabled,

  /// Specifies the list of ports that the agent will be able to listen on.
  required final pulumi.Input<List<String>> incomingConnectionsPorts,

  /// List of service names which should not use the specified proxy server.
  required final pulumi.Input<List<String>> proxyBypasses,

  /// Specifies the URL of the proxy to be used.
  required final pulumi.Input<String> proxyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionsAllowLists':
          pulumi.Input.mapInputValue<
            List<GetAgentExtensionsAllowList>,
            List<Map<String, dynamic>>
          >(
            extensionsAllowLists,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentExtensionsAllowList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionsBlockLists':
          pulumi.Input.mapInputValue<
            List<GetAgentExtensionsBlockList>,
            List<Map<String, dynamic>>
          >(
            extensionsBlockLists,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentExtensionsBlockList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionsEnabled': extensionsEnabled,
      'guestConfigurationEnabled': guestConfigurationEnabled,
      'incomingConnectionsPorts': incomingConnectionsPorts,
      'proxyBypasses': proxyBypasses,
      'proxyUrl': proxyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionsAllowLists: pulumi.decodeInput(
        map['extensionsAllowLists'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentExtensionsAllowList.fromMap),
      ),
      extensionsBlockLists: pulumi.decodeInput(
        map['extensionsBlockLists'],
        (value) =>
            pulumi.decodeObjectList(value, GetAgentExtensionsBlockList.fromMap),
      ),
      extensionsEnabled: pulumi.decodeInput(
        map['extensionsEnabled'],
        pulumi.decodeBool,
      ),
      guestConfigurationEnabled: pulumi.decodeInput(
        map['guestConfigurationEnabled'],
        pulumi.decodeBool,
      ),
      incomingConnectionsPorts: pulumi.decodeInput(
        map['incomingConnectionsPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyBypasses: pulumi.decodeInput(
        map['proxyBypasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyUrl: pulumi.decodeInput(map['proxyUrl'], pulumi.decodeString),
    );
  }
}
