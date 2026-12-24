// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_membership_spec_response_gkehub_v1beta.dart';

/// **Anthos Observability**: Spec
class const AnthosObservabilityFeatureSpecResponseGkehubV1beta({
  /// Default membership spec for unconfigured memberships
  required final pulumi.Input<
    AnthosObservabilityMembershipSpecResponseGkehubV1beta
  >
  defaultMembershipSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMembershipSpec':
          pulumi.Input.mapInputValue<
            AnthosObservabilityMembershipSpecResponseGkehubV1beta,
            Map<String, dynamic>
          >(defaultMembershipSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMembershipSpec: pulumi.decodeObjectInput(
        map['defaultMembershipSpec'],
        AnthosObservabilityMembershipSpecResponseGkehubV1beta.fromMap,
      ),
    );
  }
}
