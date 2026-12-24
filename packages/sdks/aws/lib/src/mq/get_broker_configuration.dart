// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerConfiguration({
  /// Configuration ID.
  required final pulumi.Input<String> id,

  /// Revision of the Configuration.
  required final pulumi.Input<int> revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'revision': revision};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      revision: pulumi.decodeInput(map['revision'], pulumi.decodeInt),
    );
  }
}
