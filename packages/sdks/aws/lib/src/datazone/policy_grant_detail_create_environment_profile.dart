// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyGrantDetailCreateEnvironmentProfile({
  /// Identifier of the domain unit.
  final pulumi.Input<String?>? domainUnitId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'domainUnitId': ?domainUnitId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainUnitId: pulumi.decodeOptionalInput(
        map['domainUnitId'],
        pulumi.decodeString,
      ),
    );
  }
}
