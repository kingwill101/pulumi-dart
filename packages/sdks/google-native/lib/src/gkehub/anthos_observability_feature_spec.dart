// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'anthos_observability_membership_spec.dart';

/// **Anthos Observability**: Spec
class const AnthosObservabilityFeatureSpec({
  /// Default membership spec for unconfigured memberships
  final pulumi.Input<AnthosObservabilityMembershipSpec?>? defaultMembershipSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMembershipSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AnthosObservabilityMembershipSpec,
            Map<String, dynamic>
          >(defaultMembershipSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMembershipSpec: pulumi.decodeOptionalObjectInput(
        map['defaultMembershipSpec'],
        AnthosObservabilityMembershipSpec.fromMap,
      ),
    );
  }
}
