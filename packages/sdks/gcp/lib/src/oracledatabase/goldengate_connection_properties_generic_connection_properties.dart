// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesGenericConnectionProperties({
  /// The host of the GenericConnection.
  final pulumi.Input<String?>? host,

  /// The technology type.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'host': ?host, 'technologyType': ?technologyType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
