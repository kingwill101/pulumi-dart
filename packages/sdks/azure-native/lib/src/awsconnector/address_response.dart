// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Address
class const AddressResponse({
  /// Property addressDefinition
  final pulumi.Input<String?>? addressDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressDefinition': ?addressDefinition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressDefinition: pulumi.decodeOptionalInput(
        map['addressDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
