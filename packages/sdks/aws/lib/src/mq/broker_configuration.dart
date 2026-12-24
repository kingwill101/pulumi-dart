// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BrokerConfiguration({
  /// Configuration ID.
  final pulumi.Input<String?>? id,

  /// Revision of the Configuration.
  final pulumi.Input<int?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'revision': ?revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
    );
  }
}
