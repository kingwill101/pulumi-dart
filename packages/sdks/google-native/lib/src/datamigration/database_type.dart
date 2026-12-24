// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_type_engine.dart';
import 'database_type_provider.dart';

/// A message defining the database engine and provider.
class const DatabaseType({
  /// The database engine.
  final pulumi.Input<DatabaseTypeEngine?>? engine,

  /// The database provider.
  final pulumi.Input<DatabaseTypeProvider?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engine': ?pulumi.Input.mapOptionalInputValue<DatabaseTypeEngine, String>(
        engine,
        (value) => value.wireValue,
      ),
      'provider':
          ?pulumi.Input.mapOptionalInputValue<DatabaseTypeProvider, String>(
            provider,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engine: pulumi.decodeEnumOptionalInput(
        map['engine'],
        DatabaseTypeEngine.fromValue,
      ),
      provider: pulumi.decodeEnumOptionalInput(
        map['provider'],
        DatabaseTypeProvider.fromValue,
      ),
    );
  }
}
