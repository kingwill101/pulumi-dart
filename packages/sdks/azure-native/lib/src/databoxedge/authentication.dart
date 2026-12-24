// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'symmetric_key.dart';

/// Authentication mechanism for IoT devices.
class const Authentication({
  /// Symmetric key for authentication.
  final pulumi.Input<SymmetricKey?>? symmetricKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'symmetricKey':
          ?pulumi.Input.mapOptionalInputValue<
            SymmetricKey,
            Map<String, dynamic>
          >(symmetricKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      symmetricKey: pulumi.decodeOptionalObjectInput(
        map['symmetricKey'],
        SymmetricKey.fromMap,
      ),
    );
  }
}
