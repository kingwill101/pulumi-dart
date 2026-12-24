// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object level immutability properties of the container.
class const ImmutableStorageWithVersioningResponse({
  /// This is an immutable property, when set to true it enables object level immutability at the container level.
  final pulumi.Input<bool?>? enabled,

  /// This property denotes the container level immutability to object level immutability migration state.
  required final pulumi.Input<String> migrationState,

  /// Returns the date and time the object level immutability was enabled.
  required final pulumi.Input<String> timeStamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'migrationState': migrationState,
      'timeStamp': timeStamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      migrationState: pulumi.decodeInput(
        map['migrationState'],
        pulumi.decodeString,
      ),
      timeStamp: pulumi.decodeInput(map['timeStamp'], pulumi.decodeString),
    );
  }
}
