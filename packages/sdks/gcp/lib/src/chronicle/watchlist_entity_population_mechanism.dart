// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WatchlistEntityPopulationMechanism({
  /// Entities are added manually.
  final pulumi.Input<Map<String, dynamic>?>? manual,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'manual': ?manual};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manual: pulumi.decodeOptionalInput(
        map['manual'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
