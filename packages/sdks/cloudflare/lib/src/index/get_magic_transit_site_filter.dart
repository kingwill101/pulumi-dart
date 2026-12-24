// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicTransitSiteFilter({
  /// Identifier
  final pulumi.Input<String?>? connectorid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectorid': ?connectorid};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorid: pulumi.decodeOptionalInput(
        map['connectorid'],
        pulumi.decodeString,
      ),
    );
  }
}
