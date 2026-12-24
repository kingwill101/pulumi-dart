// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage setting
class const StorageSettingResponse({
  /// Gets or sets the type of the datastore.
  final pulumi.Input<String?>? datastoreType,

  /// Gets or sets the type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datastoreType': ?datastoreType, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreType: pulumi.decodeOptionalInput(
        map['datastoreType'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
