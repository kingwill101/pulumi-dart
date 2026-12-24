// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_policy_content_bundle.dart';
import 'get_feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_policy_content_template_library.dart';

class const GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent({
  /// Configures which bundles to install and their corresponding install specs.
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle
    >
  >
  bundles,

  /// Configures the installation of the Template Library.
  required final pulumi.Input<
    List<
      GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary
    >
  >
  templateLibraries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundles':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle
            >,
            List<Map<String, dynamic>>
          >(
            bundles,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateLibraries':
          pulumi.Input.mapInputValue<
            List<
              GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary
            >,
            List<Map<String, dynamic>>
          >(
            templateLibraries,
            (value) =>
                pulumi.Input.encodeList<
                  GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundles: pulumi.decodeInput(
        map['bundles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle
              .fromMap,
        ),
      ),
      templateLibraries: pulumi.decodeInput(
        map['templateLibraries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary
              .fromMap,
        ),
      ),
    );
  }
}
