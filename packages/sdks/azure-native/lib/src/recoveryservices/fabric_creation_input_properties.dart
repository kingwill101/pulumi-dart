// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of site details provided during the time of site creation.
class const FabricCreationInputProperties({
  /// Fabric provider specific creation input.
  final pulumi.Input<dynamic>? customDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'customDetails': ?customDetails};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDetails: pulumi.decodeOptionalInput(
        map['customDetails'],
        (value) => value,
      ),
    );
  }
}
