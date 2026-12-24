// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_ref.dart';

/// Describes a network reference in a service.
class const NetworkRef({
  /// A list of endpoints that are exposed on this network.
  final pulumi.Input<List<EndpointRef>?>? endpointRefs,

  /// Name of the network
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointRefs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointRef>,
            List<Map<String, dynamic>>
          >(
            endpointRefs,
            (value) =>
                pulumi.Input.encodeList<EndpointRef, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointRefs: pulumi.decodeOptionalInput(
        map['endpointRefs'],
        (value) => pulumi.decodeObjectList(value, EndpointRef.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
