// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_extension_response.dart';

/// Configurable properties that the user can set locally via the azcmagent config command, or remotely via ARM.
class const AgentConfigurationResponse({
  /// Name of configuration mode to use. Modes are pre-defined configurations of security controls, extension allowlists and guest configuration, maintained by Microsoft.
  required final pulumi.Input<String> configMode,

  /// Array of extensions that are allowed to be installed or updated.
  required final pulumi.Input<List<ConfigurationExtensionResponse>>
  extensionsAllowList,

  /// Array of extensions that are blocked (cannot be installed or updated)
  required final pulumi.Input<List<ConfigurationExtensionResponse>>
  extensionsBlockList,

  /// Specifies whether the extension service is enabled or disabled.
  required final pulumi.Input<String> extensionsEnabled,

  /// Specified whether the guest configuration service is enabled or disabled.
  required final pulumi.Input<String> guestConfigurationEnabled,

  /// Specifies the list of ports that the agent will be able to listen on.
  required final pulumi.Input<List<String>> incomingConnectionsPorts,

  /// List of service names which should not use the specified proxy server.
  required final pulumi.Input<List<String>> proxyBypass,

  /// Specifies the URL of the proxy to be used.
  required final pulumi.Input<String> proxyUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMode': configMode,
      'extensionsAllowList':
          pulumi.Input.mapInputValue<
            List<ConfigurationExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            extensionsAllowList,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionsBlockList':
          pulumi.Input.mapInputValue<
            List<ConfigurationExtensionResponse>,
            List<Map<String, dynamic>>
          >(
            extensionsBlockList,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationExtensionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extensionsEnabled': extensionsEnabled,
      'guestConfigurationEnabled': guestConfigurationEnabled,
      'incomingConnectionsPorts': incomingConnectionsPorts,
      'proxyBypass': proxyBypass,
      'proxyUrl': proxyUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMode: pulumi.decodeInput(map['configMode'], pulumi.decodeString),
      extensionsAllowList: pulumi.decodeInput(
        map['extensionsAllowList'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationExtensionResponse.fromMap,
        ),
      ),
      extensionsBlockList: pulumi.decodeInput(
        map['extensionsBlockList'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationExtensionResponse.fromMap,
        ),
      ),
      extensionsEnabled: pulumi.decodeInput(
        map['extensionsEnabled'],
        pulumi.decodeString,
      ),
      guestConfigurationEnabled: pulumi.decodeInput(
        map['guestConfigurationEnabled'],
        pulumi.decodeString,
      ),
      incomingConnectionsPorts: pulumi.decodeInput(
        map['incomingConnectionsPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyBypass: pulumi.decodeInput(
        map['proxyBypass'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      proxyUrl: pulumi.decodeInput(map['proxyUrl'], pulumi.decodeString),
    );
  }
}
