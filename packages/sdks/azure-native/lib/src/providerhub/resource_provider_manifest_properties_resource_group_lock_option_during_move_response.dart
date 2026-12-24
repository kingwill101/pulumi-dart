// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource group lock option during move.
class const ResourceProviderManifestPropertiesResourceGroupLockOptionDuringMoveResponse({
  /// The action verb that will be blocked when the resource group is locked during move.
  final pulumi.Input<String?>? blockActionVerb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'blockActionVerb': ?blockActionVerb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockActionVerb: pulumi.decodeOptionalInput(
        map['blockActionVerb'],
        pulumi.decodeString,
      ),
    );
  }
}
