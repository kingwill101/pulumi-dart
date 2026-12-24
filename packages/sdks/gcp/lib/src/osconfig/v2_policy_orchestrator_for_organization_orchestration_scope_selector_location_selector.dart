// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2PolicyOrchestratorForOrganizationOrchestrationScopeSelectorLocationSelector({
  /// Optional. Names of the locations in scope.
  /// Format: `us-central1-a`
  final pulumi.Input<List<String>?>? includedLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'includedLocations': ?includedLocations};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includedLocations: pulumi.decodeOptionalInput(
        map['includedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
