// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_limits.dart';
import 'resource_requests.dart';

/// The resource requirements.
class const ResourceRequirements({
  /// The resource limits of this container instance.
  final pulumi.Input<ResourceLimits?>? limits,

  /// The resource requests of this container instance.
  required final pulumi.Input<ResourceRequests> requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'requests':
          pulumi.Input.mapInputValue<ResourceRequests, Map<String, dynamic>>(
            requests,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        ResourceLimits.fromMap,
      ),
      requests: pulumi.decodeObjectInput(
        map['requests'],
        ResourceRequests.fromMap,
      ),
    );
  }
}
