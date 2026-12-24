// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_tag_destination.dart';

/// Service Tag Outbound Rule for the managed network of a machine learning workspace.
class const ServiceTagOutboundRule({
  /// Category of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<dynamic>? category,

  /// Service Tag destination for a Service Tag Outbound Rule for the managed network of a machine learning workspace.
  final pulumi.Input<ServiceTagDestination?>? destination,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  final pulumi.Input<dynamic>? status,

  /// Type of a managed network Outbound Rule of a machine learning workspace.
  /// Expected value is 'ServiceTag'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': ?category,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTagDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'status': ?status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeOptionalInput(map['category'], (value) => value),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        ServiceTagDestination.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
