// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties.dart';

/// Settings concerning network injection.
class const PropertiesNetworkInjection({
  /// Network injection configuration
  final pulumi.Input<List<VirtualNetworkProperties>?>? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkProperties>,
            List<Map<String, dynamic>>
          >(
            virtualNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNetworks: pulumi.decodeOptionalInput(
        map['virtualNetworks'],
        (value) =>
            pulumi.decodeObjectList(value, VirtualNetworkProperties.fromMap),
      ),
    );
  }
}
