// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_policy_content_bundle.dart';
import 'feature_fleet_default_member_config_policycontroller_policy_controller_hub_config_policy_content_template_library.dart';

class const FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContent({
  /// Configures which bundles to install and their corresponding install specs.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle
    >?
  >?
  bundles,

  /// Configures the installation of the Template Library.
  /// Structure is documented below.
  final pulumi.Input<
    FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary?
  >?
  templateLibrary,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundles':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle
            >,
            List<Map<String, dynamic>>
          >(
            bundles,
            (value) =>
                pulumi.Input.encodeList<
                  FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateLibrary':
          ?pulumi.Input.mapOptionalInputValue<
            FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary,
            Map<String, dynamic>
          >(templateLibrary, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundles: pulumi.decodeOptionalInput(
        map['bundles'],
        (value) => pulumi.decodeObjectList(
          value,
          FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentBundle
              .fromMap,
        ),
      ),
      templateLibrary: pulumi.decodeOptionalObjectInput(
        map['templateLibrary'],
        FeatureFleetDefaultMemberConfigPolicycontrollerPolicyControllerHubConfigPolicyContentTemplateLibrary
            .fromMap,
      ),
    );
  }
}
