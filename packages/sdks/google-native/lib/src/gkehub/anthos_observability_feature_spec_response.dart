// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_membership_spec_response.dart';

/// **Anthos Observability**: Spec
class const AnthosObservabilityFeatureSpecResponse({
  /// Default membership spec for unconfigured memberships
  required final pulumi.Input<AnthosObservabilityMembershipSpecResponse>
  defaultMembershipSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMembershipSpec':
          pulumi.Input.mapInputValue<
            AnthosObservabilityMembershipSpecResponse,
            Map<String, dynamic>
          >(defaultMembershipSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMembershipSpec: pulumi.decodeObjectInput(
        map['defaultMembershipSpec'],
        AnthosObservabilityMembershipSpecResponse.fromMap,
      ),
    );
  }
}
