// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_adapter_response.dart';

/// Network configuration.
class const NetworkConfigurationResponse({
  /// List of network adapters.
  final pulumi.Input<List<NetworkAdapterResponse>?>? networkAdapters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkAdapters':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkAdapterResponse>,
            List<Map<String, dynamic>>
          >(
            networkAdapters,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkAdapterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkAdapters: pulumi.decodeOptionalInput(
        map['networkAdapters'],
        (value) =>
            pulumi.decodeObjectList(value, NetworkAdapterResponse.fromMap),
      ),
    );
  }
}
