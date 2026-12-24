// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// network service design group properties.
class const NetworkServiceDesignGroupPropertiesFormat({
  /// The network service design group description.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': ?description};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
