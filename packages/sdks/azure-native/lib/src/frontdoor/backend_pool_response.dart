// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backend_response.dart';
import 'sub_resource_response.dart';

/// A backend pool is a collection of backends that can be routed to.
class const BackendPoolResponse({
  /// The set of backends for this pool
  final pulumi.Input<List<BackendResponse>?>? backends,

  /// L7 health probe settings for a backend pool
  final pulumi.Input<SubResourceResponse?>? healthProbeSettings,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Load balancing settings for a backend pool
  final pulumi.Input<SubResourceResponse?>? loadBalancingSettings,

  /// Resource name.
  final pulumi.Input<String?>? name,

  /// Resource status.
  required final pulumi.Input<String> resourceState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backends':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackendResponse>,
            List<Map<String, dynamic>>
          >(
            backends,
            (value) =>
                pulumi.Input.encodeList<BackendResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'healthProbeSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(healthProbeSettings, (value) => value.toMap()),
      'id': ?id,
      'loadBalancingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(loadBalancingSettings, (value) => value.toMap()),
      'name': ?name,
      'resourceState': resourceState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backends: pulumi.decodeOptionalInput(
        map['backends'],
        (value) => pulumi.decodeObjectList(value, BackendResponse.fromMap),
      ),
      healthProbeSettings: pulumi.decodeOptionalObjectInput(
        map['healthProbeSettings'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      loadBalancingSettings: pulumi.decodeOptionalObjectInput(
        map['loadBalancingSettings'],
        SubResourceResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceState: pulumi.decodeInput(
        map['resourceState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
