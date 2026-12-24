// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend.dart';
import 'sub_resource.dart';

/// A backend pool is a collection of backends that can be routed to.
class const BackendPool({
  /// The set of backends for this pool
  final pulumi.Input<List<Backend>?>? backends,

  /// L7 health probe settings for a backend pool
  final pulumi.Input<SubResource?>? healthProbeSettings,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load balancing settings for a backend pool
  final pulumi.Input<SubResource?>? loadBalancingSettings,

  /// Resource name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<Backend>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) => pulumi.Input.encodeList<Backend, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'healthProbeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(healthProbeSettings, (value) => value.toMap()),
      'id': ?id,
      'loadBalancingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(loadBalancingSettings, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) => pulumi.decodeObjectList(value, Backend.fromMap),
      ),
      healthProbeSettings: pulumi.decodeOptionalObjectInput(
        map['healthProbeSettings'],
        SubResource.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancingSettings: pulumi.decodeOptionalObjectInput(
        map['loadBalancingSettings'],
        SubResource.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
