// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_response.dart';

/// Settings concerning network injection.
class const PropertiesNetworkInjectionResponse({
  /// Network injection configuration
  final pulumi.Input<List<VirtualNetworkPropertiesResponse>?>? virtualNetworks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'virtualNetworks':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            virtualNetworks,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      virtualNetworks: pulumi.decodeOptionalInput(
        map['virtualNetworks'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
