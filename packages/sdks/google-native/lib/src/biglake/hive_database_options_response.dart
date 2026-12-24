// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Options of a Hive database.
class const HiveDatabaseOptionsResponse({
  /// Cloud Storage folder URI where the database data is stored, starting with "gs://".
  required final pulumi.Input<String> locationUri,

  /// Stores user supplied Hive database parameters.
  required final pulumi.Input<Map<String, String>> parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationUri': locationUri,
      'parameters': parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationUri: pulumi.decodeInput(map['locationUri'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
