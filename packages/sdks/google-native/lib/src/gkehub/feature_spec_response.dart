// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'membership_spec_response.dart';

/// **Workload Certificate**: The Hub-wide input for the WorkloadCertificate feature.
class const FeatureSpecResponse({
  /// Specifies default membership spec. Users can override the default in the member_configs for each member.
  required final pulumi.Input<MembershipSpecResponse> defaultConfig,

  /// Immutable. Specifies CA configuration.
  required final pulumi.Input<String> provisionGoogleCa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfig':
          pulumi.Input.mapInputValue<
            MembershipSpecResponse,
            Map<String, dynamic>
          >(defaultConfig, (value) => value.toMap()),
      'provisionGoogleCa': provisionGoogleCa,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfig: pulumi.decodeObjectInput(
        map['defaultConfig'],
        MembershipSpecResponse.fromMap,
      ),
      provisionGoogleCa: pulumi.decodeInput(
        map['provisionGoogleCa'],
        pulumi.decodeString,
      ),
    );
  }
}
