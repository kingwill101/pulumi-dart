// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource for a regional service location.
class const SqlDedicatedGatewayRegionalServiceResourceResponse({
  /// The location name.
  required final pulumi.Input<String> location,

  /// The regional service name.
  required final pulumi.Input<String> name,

  /// The regional endpoint for SqlDedicatedGateway.
  required final pulumi.Input<String> sqlDedicatedGatewayEndpoint,

  /// Describes the status of a service.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'name': name,
      'sqlDedicatedGatewayEndpoint': sqlDedicatedGatewayEndpoint,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sqlDedicatedGatewayEndpoint: pulumi.decodeInput(
        map['sqlDedicatedGatewayEndpoint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
