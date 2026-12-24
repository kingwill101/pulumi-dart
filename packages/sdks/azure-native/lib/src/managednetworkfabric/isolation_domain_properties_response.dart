// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Isolation Domain Properties.
class const IsolationDomainPropertiesResponse({
  /// Type of encapsulation.
  final pulumi.Input<String?>? encapsulation,

  /// List of Neighbor Group IDs.
  final pulumi.Input<List<String>?>? neighborGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encapsulation': ?encapsulation,
      'neighborGroupIds': ?neighborGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encapsulation: pulumi.decodeOptionalInput(
        map['encapsulation'],
        pulumi.decodeString,
      ),
      neighborGroupIds: pulumi.decodeOptionalInput(
        map['neighborGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
