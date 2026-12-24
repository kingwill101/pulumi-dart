// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the properties for automatic resolution.
class const AutomaticResolutionPropertiesResponse({
  /// Gets the MoveResource ARM ID of
  /// the dependent resource if the resolution type is Automatic.
  final pulumi.Input<String?>? moveResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'moveResourceId': ?moveResourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moveResourceId: pulumi.decodeOptionalInput(
        map['moveResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
