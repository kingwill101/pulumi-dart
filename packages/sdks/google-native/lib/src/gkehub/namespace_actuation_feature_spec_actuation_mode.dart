import 'package:pulumi/pulumi.dart' as pulumi;

/// actuation_mode controls the behavior of the controller
enum NamespaceActuationFeatureSpecActuationMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  actuationModeUnspecified("ACTUATION_MODE_UNSPECIFIED"),
  actuationModeCreateAndDeleteIfCreated(
    "ACTUATION_MODE_CREATE_AND_DELETE_IF_CREATED",
  ),
  actuationModeAddAndRemoveFleetLabels(
    "ACTUATION_MODE_ADD_AND_REMOVE_FLEET_LABELS",
  );

  static NamespaceActuationFeatureSpecActuationMode fromValue(String value) =>
      switch (value) {
        "ACTUATION_MODE_UNSPECIFIED" => .actuationModeUnspecified,
        "ACTUATION_MODE_CREATE_AND_DELETE_IF_CREATED" =>
          .actuationModeCreateAndDeleteIfCreated,
        "ACTUATION_MODE_ADD_AND_REMOVE_FLEET_LABELS" =>
          .actuationModeAddAndRemoveFleetLabels,
        _ => throw ArgumentError(
          'Unknown NamespaceActuationFeatureSpecActuationMode value: $value',
        ),
      };
}
