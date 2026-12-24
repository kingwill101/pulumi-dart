// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single flow version with specified traffic allocation.
class const GoogleCloudDialogflowCxV3beta1VersionVariantsVariantResponse({
  /// Whether the variant is for the control group.
  required final pulumi.Input<bool> isControlGroup,

  /// Percentage of the traffic which should be routed to this version of flow. Traffic allocation for a single flow must sum up to 1.0.
  required final pulumi.Input<double> trafficAllocation,

  /// The name of the flow version. Format: `projects//locations//agents//flows//versions/`.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isControlGroup': isControlGroup,
      'trafficAllocation': trafficAllocation,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isControlGroup: pulumi.decodeInput(
        map['isControlGroup'],
        pulumi.decodeBool,
      ),
      trafficAllocation: pulumi.decodeInput(
        map['trafficAllocation'],
        pulumi.decodeNumber,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
