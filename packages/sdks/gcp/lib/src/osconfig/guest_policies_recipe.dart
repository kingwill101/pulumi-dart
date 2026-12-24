// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guest_policies_recipe_artifact.dart';
import 'guest_policies_recipe_install_step.dart';
import 'guest_policies_recipe_update_step.dart';

class const GuestPoliciesRecipe({
  /// Resources available to be used in the steps in the recipe.
  /// Structure is documented below.
  final pulumi.Input<List<GuestPoliciesRecipeArtifact>?>? artifacts,

  /// Default is INSTALLED. The desired state the agent should maintain for this recipe.
  /// INSTALLED: The software recipe is installed on the instance but won't be updated to new versions.
  /// INSTALLED_KEEP_UPDATED: The software recipe is installed on the instance. The recipe is updated to a higher version,
  /// if a higher version of the recipe is assigned to this instance.
  /// REMOVE: Remove is unsupported for software recipes and attempts to create or update a recipe to the REMOVE state is rejected.
  /// Default value is `INSTALLED`.
  /// Possible values are: `INSTALLED`, `UPDATED`, `REMOVED`.
  final pulumi.Input<String?>? desiredState,

  /// Actions to be taken for installing this recipe. On failure it stops executing steps and does not attempt another installation.
  /// Any steps taken (including partially completed steps) are not rolled back.
  /// Structure is documented below.
  final pulumi.Input<List<GuestPoliciesRecipeInstallStep>?>? installSteps,

  /// Unique identifier for the recipe. Only one recipe with a given name is installed on an instance.
  /// Names are also used to identify resources which helps to determine whether guest policies have conflicts.
  /// This means that requests to create multiple recipes with the same name and version are rejected since they
  /// could potentially have conflicting assignments.
  required final pulumi.Input<String> name,

  /// Actions to be taken for updating this recipe. On failure it stops executing steps and does not attempt another update for this recipe.
  /// Any steps taken (including partially completed steps) are not rolled back.
  /// Structure is documented below.
  final pulumi.Input<List<GuestPoliciesRecipeUpdateStep>?>? updateSteps,

  /// The version of this software recipe. Version can be up to 4 period separated numbers (e.g. 12.34.56.78).
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestPoliciesRecipeArtifact>,
            List<Map<String, dynamic>>
          >(
            artifacts,
            (value) =>
                pulumi.Input.encodeList<
                  GuestPoliciesRecipeArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'desiredState': ?desiredState,
      'installSteps':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestPoliciesRecipeInstallStep>,
            List<Map<String, dynamic>>
          >(
            installSteps,
            (value) =>
                pulumi.Input.encodeList<
                  GuestPoliciesRecipeInstallStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'updateSteps':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuestPoliciesRecipeUpdateStep>,
            List<Map<String, dynamic>>
          >(
            updateSteps,
            (value) =>
                pulumi.Input.encodeList<
                  GuestPoliciesRecipeUpdateStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifacts: pulumi.decodeOptionalInput(
        map['artifacts'],
        (value) =>
            pulumi.decodeObjectList(value, GuestPoliciesRecipeArtifact.fromMap),
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      installSteps: pulumi.decodeOptionalInput(
        map['installSteps'],
        (value) => pulumi.decodeObjectList(
          value,
          GuestPoliciesRecipeInstallStep.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      updateSteps: pulumi.decodeOptionalInput(
        map['updateSteps'],
        (value) => pulumi.decodeObjectList(
          value,
          GuestPoliciesRecipeUpdateStep.fromMap,
        ),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
