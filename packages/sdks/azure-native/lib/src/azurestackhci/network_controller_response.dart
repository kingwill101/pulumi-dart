// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// network controller config for SDN Integration to deploy AzureStackHCI Cluster.
class const NetworkControllerResponse({
  /// macAddressPoolStart of network controller used for SDN Integration.
  final pulumi.Input<String?>? macAddressPoolStart,

  /// macAddressPoolStop of network controller used for SDN Integration.
  final pulumi.Input<String?>? macAddressPoolStop,

  /// NetworkVirtualizationEnabled of network controller used for SDN Integration.
  final pulumi.Input<bool?>? networkVirtualizationEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'macAddressPoolStart': ?macAddressPoolStart,
      'macAddressPoolStop': ?macAddressPoolStop,
      'networkVirtualizationEnabled': ?networkVirtualizationEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      macAddressPoolStart: pulumi.decodeOptionalInput(
        map['macAddressPoolStart'],
        pulumi.decodeString,
      ),
      macAddressPoolStop: pulumi.decodeOptionalInput(
        map['macAddressPoolStop'],
        pulumi.decodeString,
      ),
      networkVirtualizationEnabled: pulumi.decodeOptionalInput(
        map['networkVirtualizationEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
