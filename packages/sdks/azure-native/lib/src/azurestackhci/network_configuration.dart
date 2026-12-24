// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_adapter.dart';

/// Network configuration.
class const NetworkConfiguration({
  /// List of network adapters.
  final pulumi.Input<List<NetworkAdapter>?>? networkAdapters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkAdapters':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkAdapter>,
            List<Map<String, dynamic>>
          >(
            networkAdapters,
            (value) =>
                pulumi.Input.encodeList<NetworkAdapter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkAdapters: pulumi.decodeOptionalInput(
        map['networkAdapters'],
        (value) => pulumi.decodeObjectList(value, NetworkAdapter.fromMap),
      ),
    );
  }
}
