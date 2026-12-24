// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_destination.dart';

/// Private Endpoint Outbound Rule for the managed network of a machine learning workspace.
class const PrivateEndpointOutboundRule({
  /// Category of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<dynamic>? category,

  /// Private Endpoint destination for a Private Endpoint Outbound Rule for the managed network of a machine learning workspace.
  final pulumi.Input<PrivateEndpointDestination?>? destination,
  final pulumi.Input<List<String>?>? fqdns,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<dynamic>? status,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  /// Expected value is 'PrivateEndpoint'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'fqdns': ?fqdns,
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(map['category'], (value) => value),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        PrivateEndpointDestination.fromMap,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
