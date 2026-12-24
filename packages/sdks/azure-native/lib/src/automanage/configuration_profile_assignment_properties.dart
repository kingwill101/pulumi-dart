// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Automanage configuration profile assignment properties.
class const ConfigurationProfileAssignmentProperties({
  /// The Automanage configurationProfile ARM Resource URI.
  final pulumi.Input<String?>? configurationProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'configurationProfile': ?configurationProfile};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationProfile: pulumi.decodeOptionalInput(
        map['configurationProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
