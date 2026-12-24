// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_engine_info_engine.dart';

/// The type and version of a source or destination database.
class const DatabaseEngineInfo({
  /// Engine type.
  required final pulumi.Input<DatabaseEngineInfoEngine> engine,

  /// Engine version, for example "12.c.1".
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': pulumi.Input.mapInputValue<DatabaseEngineInfoEngine, String>(
        engine,
        (value) => value.wireValue,
      ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeEnumInput(
        map['engine'],
        DatabaseEngineInfoEngine.fromValue,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
