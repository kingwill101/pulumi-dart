// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration to bind a ContainerApp to a dev ContainerApp Service
class const ServiceBindResponse({
  /// Type of the client to be used to connect to the service
  final pulumi.Input<String?>? clientType,

  /// Customized keys for customizing injected values to the app
  final pulumi.Input<Map<String, String>?>? customizedKeys,

  /// Name of the service bind
  final pulumi.Input<String?>? name,

  /// Resource id of the target service
  final pulumi.Input<String?>? serviceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientType': ?clientType,
      'customizedKeys': ?customizedKeys,
      'name': ?name,
      'serviceId': ?serviceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientType: pulumi.decodeOptionalInput(
        map['clientType'],
        pulumi.decodeString,
      ),
      customizedKeys: pulumi.decodeOptionalInput(
        map['customizedKeys'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
    );
  }
}
