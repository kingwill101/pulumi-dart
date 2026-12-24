// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Fabric provider specific settings.
class const AzureFabricCreationInput({
  /// Gets the class type.
  /// Expected value is 'Azure'.
  required final pulumi.Input<String> instanceType,

  /// The Location.
  final pulumi.Input<String?>? location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceType': instanceType,
      'location': ?location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
    );
  }
}
