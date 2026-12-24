// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_claim.dart';

/// ResourceRequirements describes the compute resource requirements.
class const ResourceRequirements({
  /// Claims lists the names of resources, defined in spec.resourceClaims, that are used by this container.
  ///
  /// This field depends on the DynamicResourceAllocation feature gate.
  ///
  /// This field is immutable. It can only be set for containers.
  final pulumi.Input<List<ResourceClaim>?>? claims,

  /// Limits describes the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
  final pulumi.Input<Map<String, String>?>? limits,

  /// Requests describes the minimum amount of compute resources required. If Requests is omitted for a container, it defaults to Limits if that is explicitly specified, otherwise to an implementation-defined value. Requests cannot exceed Limits. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
  final pulumi.Input<Map<String, String>?>? requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claims':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceClaim>,
            List<Map<String, dynamic>>
          >(
            claims,
            (value) =>
                pulumi.Input.encodeList<ResourceClaim, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'limits': ?limits,
      'requests': ?requests,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claims: pulumi.decodeOptionalInput(
        map['claims'],
        (value) => pulumi.decodeObjectList(value, ResourceClaim.fromMap),
      ),
      limits: pulumi.decodeOptionalInput(
        map['limits'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requests: pulumi.decodeOptionalInput(
        map['requests'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
