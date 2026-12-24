// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'networking_route.dart';

/// Networking configuration for the pipeline group instance.
class const NetworkingConfiguration({
  /// External networking mode.
  required final pulumi.Input<dynamic> externalNetworkingMode,

  /// The address exposed on the cluster. Example: azuremonitorpipeline.contoso.com.
  final pulumi.Input<String?>? host,

  /// Networking routes configuration.
  required final pulumi.Input<List<NetworkingRoute>> routes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalNetworkingMode': externalNetworkingMode,
      'host': ?host,
      'routes':
          pulumi.Input.mapInputValue<
            List<NetworkingRoute>,
            List<Map<String, dynamic>>
          >(
            routes,
            (value) =>
                pulumi.Input.encodeList<NetworkingRoute, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalNetworkingMode: pulumi.decodeInput(
        map['externalNetworkingMode'],
        (value) => value,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      routes: pulumi.decodeInput(
        map['routes'],
        (value) => pulumi.decodeObjectList(value, NetworkingRoute.fromMap),
      ),
    );
  }
}
