// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_spec_provision_google_ca.dart';
import 'membership_spec.dart';

/// **Workload Certificate**: The Hub-wide input for the WorkloadCertificate feature.
class const FeatureSpec({
  /// Specifies default membership spec. Users can override the default in the member_configs for each member.
  final pulumi.Input<MembershipSpec?>? defaultConfig,

  /// Immutable. Specifies CA configuration.
  final pulumi.Input<FeatureSpecProvisionGoogleCa?>? provisionGoogleCa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipSpec,
            Map<String, dynamic>
          >(defaultConfig, (value) => value.toMap()),
      'provisionGoogleCa':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureSpecProvisionGoogleCa,
            String
          >(provisionGoogleCa, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultConfig: pulumi.decodeOptionalObjectInput(
        map['defaultConfig'],
        MembershipSpec.fromMap,
      ),
      provisionGoogleCa: pulumi.decodeEnumOptionalInput(
        map['provisionGoogleCa'],
        FeatureSpecProvisionGoogleCa.fromValue,
      ),
    );
  }
}
