// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionCloudResource({
  /// (Output)
  /// The account ID of the service created for the purpose of this connection.
  final pulumi.Input<String?>? serviceAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAccountId': ?serviceAccountId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccountId: pulumi.decodeOptionalInput(
        map['serviceAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
