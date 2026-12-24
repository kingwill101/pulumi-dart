// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config_configmanagement.dart';
import 'feature_fleet_default_member_config_mesh.dart';
import 'feature_fleet_default_member_config_policycontroller.dart';

class const FeatureFleetDefaultMemberConfig({
  /// Config Management spec
  /// Structure is documented below.
  final pulumi.Input<FeatureFleetDefaultMemberConfigConfigmanagement?>?
  configmanagement,

  /// Service Mesh spec
  /// Structure is documented below.
  final pulumi.Input<FeatureFleetDefaultMemberConfigMesh?>? mesh,

  /// Policy Controller spec
  /// Structure is documented below.
  final pulumi.Input<FeatureFleetDefaultMemberConfigPolicycontroller?>?
  policycontroller,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagement':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigConfigmanagement,
            Map<String, dynamic>
          >(configmanagement, (value) => value.toMap()),
      'mesh':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigMesh,
            Map<String, dynamic>
          >(mesh, (value) => value.toMap()),
      'policycontroller':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigPolicycontroller,
            Map<String, dynamic>
          >(policycontroller, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagement: pulumi.decodeOptionalObjectInput(
        map['configmanagement'],
        FeatureFleetDefaultMemberConfigConfigmanagement.fromMap,
      ),
      mesh: pulumi.decodeOptionalObjectInput(
        map['mesh'],
        FeatureFleetDefaultMemberConfigMesh.fromMap,
      ),
      policycontroller: pulumi.decodeOptionalObjectInput(
        map['policycontroller'],
        FeatureFleetDefaultMemberConfigPolicycontroller.fromMap,
      ),
    );
  }
}
