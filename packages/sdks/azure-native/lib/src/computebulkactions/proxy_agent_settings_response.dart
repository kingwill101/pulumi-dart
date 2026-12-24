// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'host_endpoint_settings_response.dart';

/// Specifies ProxyAgent settings for the virtual machine or virtual machine scale set. Minimum api-version: 2023-09-01.
class const ProxyAgentSettingsResponse({
  /// Specify whether to implicitly install the ProxyAgent Extension. This option is currently applicable only for Linux Os.
  final pulumi.Input<bool?>? addProxyAgentExtension,

  /// Specifies whether ProxyAgent feature should be enabled on the virtual machine or virtual machine scale set.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the IMDS endpoint settings while creating the virtual machine or virtual machine scale set. Minimum api-version: 2024-03-01.
  final pulumi.Input<HostEndpointSettingsResponse?>? imds,

  /// Increase the value of this property allows users to reset the key used for securing communication channel between guest and host.
  final pulumi.Input<int?>? keyIncarnationId,

  /// Specifies the mode that ProxyAgent will execute on. Warning: this property has been deprecated, please specify 'mode' under particular hostendpoint setting.
  final pulumi.Input<String?>? mode,

  /// Specifies the Wire Server endpoint settings while creating the virtual machine or virtual machine scale set. Minimum api-version: 2024-03-01.
  final pulumi.Input<HostEndpointSettingsResponse?>? wireServer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addProxyAgentExtension': ?addProxyAgentExtension,
      'enabled': ?enabled,
      'imds':
          ?pulumi.Input.mapOptionalInputValue<
            HostEndpointSettingsResponse,
            Map<String, dynamic>
          >(imds, (value) => value.toMap()),
      'keyIncarnationId': ?keyIncarnationId,
      'mode': ?mode,
      'wireServer':
          ?pulumi.Input.mapOptionalInputValue<
            HostEndpointSettingsResponse,
            Map<String, dynamic>
          >(wireServer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addProxyAgentExtension: pulumi.decodeOptionalInput(
        map['addProxyAgentExtension'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      imds: pulumi.decodeOptionalObjectInput(
        map['imds'],
        HostEndpointSettingsResponse.fromMap,
      ),
      keyIncarnationId: pulumi.decodeOptionalInput(
        map['keyIncarnationId'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      wireServer: pulumi.decodeOptionalObjectInput(
        map['wireServer'],
        HostEndpointSettingsResponse.fromMap,
      ),
    );
  }
}
