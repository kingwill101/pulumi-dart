// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseHiveOptions({
  /// Cloud Storage folder URI where the database data is stored, starting with "gs://".
  final pulumi.Input<String?>? locationUri,

  /// Stores user supplied Hive database parameters. An object containing a
  /// list of"key": value pairs.
  /// Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationUri': ?locationUri,
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationUri: pulumi.decodeOptionalInput(
        map['locationUri'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
