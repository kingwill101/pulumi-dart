// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource for a regional service location.
class const GraphAPIComputeRegionalServiceResourceResponse({
  /// The regional endpoint for GraphAPICompute.
  required final pulumi.Input<String> graphApiComputeEndpoint,

  /// The location name.
  required final pulumi.Input<String> location,

  /// The regional service name.
  required final pulumi.Input<String> name,

  /// Describes the status of a service.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'graphApiComputeEndpoint': graphApiComputeEndpoint,
      'location': location,
      'name': name,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      graphApiComputeEndpoint: pulumi.decodeInput(
        map['graphApiComputeEndpoint'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
