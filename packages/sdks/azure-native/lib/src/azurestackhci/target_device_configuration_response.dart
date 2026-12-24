// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_configuration_response.dart';
import 'storage_configuration_response.dart';
import 'time_configuration_response.dart';
import 'web_proxy_configuration_response.dart';

/// Device configuration.
class const TargetDeviceConfigurationResponse({
  /// Hostname of the device.
  final pulumi.Input<String?>? hostName,

  /// Network configuration.
  final pulumi.Input<NetworkConfigurationResponse?>? network,

  /// Storage configuration.
  final pulumi.Input<StorageConfigurationResponse?>? storage,

  /// Time configuration.
  final pulumi.Input<TimeConfigurationResponse?>? time,

  /// Web proxy configuration.
  final pulumi.Input<WebProxyConfigurationResponse?>? webProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': ?hostName,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfigurationResponse,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            StorageConfigurationResponse,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'time':
          ?pulumi.Input.mapOptionalInputValue<
            TimeConfigurationResponse,
            Map<String, dynamic>
          >(time, (value) => value.toMap()),
      'webProxy':
          ?pulumi.Input.mapOptionalInputValue<
            WebProxyConfigurationResponse,
            Map<String, dynamic>
          >(webProxy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeOptionalInput(
        map['hostName'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        NetworkConfigurationResponse.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        StorageConfigurationResponse.fromMap,
      ),
      time: pulumi.decodeOptionalObjectInput(
        map['time'],
        TimeConfigurationResponse.fromMap,
      ),
      webProxy: pulumi.decodeOptionalObjectInput(
        map['webProxy'],
        WebProxyConfigurationResponse.fromMap,
      ),
    );
  }
}
