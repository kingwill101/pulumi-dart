// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_configuration.dart';
import 'storage_configuration.dart';
import 'time_configuration.dart';
import 'web_proxy_configuration.dart';

/// Device configuration.
class const TargetDeviceConfiguration({
  /// Hostname of the device.
  final pulumi.Input<String?>? hostName,

  /// Network configuration.
  final pulumi.Input<NetworkConfiguration?>? network,

  /// Storage configuration.
  final pulumi.Input<StorageConfiguration?>? storage,

  /// Time configuration.
  final pulumi.Input<TimeConfiguration?>? time,

  /// Web proxy configuration.
  final pulumi.Input<WebProxyConfiguration?>? webProxy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': ?hostName,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfiguration,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            StorageConfiguration,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'time':
          ?pulumi.Input.mapOptionalInputValue<
            TimeConfiguration,
            Map<String, dynamic>
          >(time, (value) => value.toMap()),
      'webProxy':
          ?pulumi.Input.mapOptionalInputValue<
            WebProxyConfiguration,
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
        NetworkConfiguration.fromMap,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        StorageConfiguration.fromMap,
      ),
      time: pulumi.decodeOptionalObjectInput(
        map['time'],
        TimeConfiguration.fromMap,
      ),
      webProxy: pulumi.decodeOptionalObjectInput(
        map['webProxy'],
        WebProxyConfiguration.fromMap,
      ),
    );
  }
}
