// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional Service settings in vnet injection instance
class ServiceVNetAddonsResponse {
  /// Indicates whether the data plane components(log stream, app connect, remote debugging) in vnet injection instance could be accessed from internet.
  final pulumi.Input<bool?>? dataPlanePublicEndpoint;

  /// Indicates whether the log stream in vnet injection instance could be accessed from internet.
  final pulumi.Input<bool?>? logStreamPublicEndpoint;

  /// Creates a new [ServiceVNetAddonsResponse].
  /// [dataPlanePublicEndpoint] Indicates whether the data plane components(log stream, app connect, remote debugging) in vnet injection instance could be accessed from internet.
  /// [logStreamPublicEndpoint] Indicates whether the log stream in vnet injection instance could be accessed from internet.
  new({
    pulumi.Input<bool?>? dataPlanePublicEndpoint,
    pulumi.Input<bool?>? logStreamPublicEndpoint,
  }) : dataPlanePublicEndpoint =
           dataPlanePublicEndpoint ?? pulumi.Input.fromValue(false),
       logStreamPublicEndpoint =
           logStreamPublicEndpoint ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataPlanePublicEndpoint': ?dataPlanePublicEndpoint,
      'logStreamPublicEndpoint': ?logStreamPublicEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataPlanePublicEndpoint: pulumi.decodeOptionalInput(
        map['dataPlanePublicEndpoint'],
        pulumi.decodeBool,
      ),
      logStreamPublicEndpoint: pulumi.decodeOptionalInput(
        map['logStreamPublicEndpoint'],
        pulumi.decodeBool,
      ),
    );
  }
}
