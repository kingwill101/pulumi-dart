// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// **Service Mesh**: Spec for a single Membership for the servicemesh feature
class const ServiceMeshMembershipSpecResponseGkehubV1alpha({
  /// Deprecated: use `management` instead Enables automatic control plane management.
  required final pulumi.Input<String> controlPlane,

  /// Determines which release channel to use for default injection and service mesh APIs.
  required final pulumi.Input<String> defaultChannel,

  /// Enables automatic Service Mesh management.
  required final pulumi.Input<String> management,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlPlane': controlPlane,
      'defaultChannel': defaultChannel,
      'management': management,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlPlane: pulumi.decodeInput(
        map['controlPlane'],
        pulumi.decodeString,
      ),
      defaultChannel: pulumi.decodeInput(
        map['defaultChannel'],
        pulumi.decodeString,
      ),
      management: pulumi.decodeInput(map['management'], pulumi.decodeString),
    );
  }
}
