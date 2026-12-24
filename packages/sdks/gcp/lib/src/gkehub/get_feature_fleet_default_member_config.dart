// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config_configmanagement.dart';
import 'get_feature_fleet_default_member_config_mesh.dart';
import 'get_feature_fleet_default_member_config_policycontroller.dart';

class const GetFeatureFleetDefaultMemberConfig({
  /// Config Management spec
  required final pulumi.Input<
    List<GetFeatureFleetDefaultMemberConfigConfigmanagement>
  >
  configmanagements,

  /// Service Mesh spec
  required final pulumi.Input<List<GetFeatureFleetDefaultMemberConfigMesh>>
  meshes,

  /// Policy Controller spec
  required final pulumi.Input<
    List<GetFeatureFleetDefaultMemberConfigPolicycontroller>
  >
  policycontrollers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configmanagements':
          pulumi.Input.mapInputValue<
            List<GetFeatureFleetDefaultMemberConfigConfigmanagement>,
            List<Map<String, dynamic>>
          >(
            configmanagements,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigConfigmanagement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'meshes':
          pulumi.Input.mapInputValue<
            List<GetFeatureFleetDefaultMemberConfigMesh>,
            List<Map<String, dynamic>>
          >(
            meshes,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigMesh,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policycontrollers':
          pulumi.Input.mapInputValue<
            List<GetFeatureFleetDefaultMemberConfigPolicycontroller>,
            List<Map<String, dynamic>>
          >(
            policycontrollers,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontroller,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configmanagements: pulumi.decodeInput(
        map['configmanagements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigConfigmanagement.fromMap,
        ),
      ),
      meshes: pulumi.decodeInput(
        map['meshes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigMesh.fromMap,
        ),
      ),
      policycontrollers: pulumi.decodeInput(
        map['policycontrollers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontroller.fromMap,
        ),
      ),
    );
  }
}
