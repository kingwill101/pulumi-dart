// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationStoreSecondaryWriteKey({
  /// The Connection String for this Access Key - consisting of the Endpoint, ID, and Secret.
  final pulumi.Input<String?>? connectionString,

  /// The ID of the Access Key.
  final pulumi.Input<String?>? id,

  /// The Secret of the Access Key.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': ?connectionString,
      'id': ?id,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}
