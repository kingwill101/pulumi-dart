// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_membership_spec_gkehub_v1beta.dart';

/// **Anthos Observability**: Spec
class const AnthosObservabilityFeatureSpecGkehubV1beta({
  /// Default membership spec for unconfigured memberships
  final pulumi.Input<AnthosObservabilityMembershipSpecGkehubV1beta?>?
  defaultMembershipSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMembershipSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AnthosObservabilityMembershipSpecGkehubV1beta,
            Map<String, dynamic>
          >(defaultMembershipSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMembershipSpec: pulumi.decodeOptionalObjectInput(
        map['defaultMembershipSpec'],
        AnthosObservabilityMembershipSpecGkehubV1beta.fromMap,
      ),
    );
  }
}
