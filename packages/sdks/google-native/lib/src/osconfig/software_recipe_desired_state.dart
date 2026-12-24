import 'package:pulumi/pulumi.dart' as pulumi;

/// Default is INSTALLED. The desired state the agent should maintain for this recipe. INSTALLED: The software recipe is installed on the instance but won't be updated to new versions. UPDATED: The software recipe is installed on the instance. The recipe is updated to a higher version, if a higher version of the recipe is assigned to this instance. REMOVE: Remove is unsupported for software recipes and attempts to create or update a recipe to the REMOVE state is rejected.
enum SoftwareRecipeDesiredState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  desiredStateUnspecified("DESIRED_STATE_UNSPECIFIED"),
  installed("INSTALLED"),
  updated("UPDATED"),
  removed("REMOVED");

  static SoftwareRecipeDesiredState fromValue(String value) => switch (value) {
    "DESIRED_STATE_UNSPECIFIED" => .desiredStateUnspecified,
    "INSTALLED" => .installed,
    "UPDATED" => .updated,
    "REMOVED" => .removed,
    _ => throw ArgumentError(
      'Unknown SoftwareRecipeDesiredState value: $value',
    ),
  };
}
