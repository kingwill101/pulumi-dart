// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabasePostgresqlConfigPgbouncer({
  final pulumi.Input<int?>? autodbIdleTimeout,
  final pulumi.Input<int?>? autodbMaxDbConnections,
  final pulumi.Input<String?>? autodbPoolMode,
  final pulumi.Input<int?>? autodbPoolSize,
  final pulumi.Input<List<String>?>? ignoreStartupParameters,
  final pulumi.Input<int?>? minPoolSize,
  final pulumi.Input<int?>? serverIdleTimeout,
  final pulumi.Input<int?>? serverLifetime,
  final pulumi.Input<bool?>? serverResetQueryAlways,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autodbIdleTimeout': ?autodbIdleTimeout,
      'autodbMaxDbConnections': ?autodbMaxDbConnections,
      'autodbPoolMode': ?autodbPoolMode,
      'autodbPoolSize': ?autodbPoolSize,
      'ignoreStartupParameters': ?ignoreStartupParameters,
      'minPoolSize': ?minPoolSize,
      'serverIdleTimeout': ?serverIdleTimeout,
      'serverLifetime': ?serverLifetime,
      'serverResetQueryAlways': ?serverResetQueryAlways,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autodbIdleTimeout: pulumi.decodeOptionalInput(
        map['autodbIdleTimeout'],
        pulumi.decodeInt,
      ),
      autodbMaxDbConnections: pulumi.decodeOptionalInput(
        map['autodbMaxDbConnections'],
        pulumi.decodeInt,
      ),
      autodbPoolMode: pulumi.decodeOptionalInput(
        map['autodbPoolMode'],
        pulumi.decodeString,
      ),
      autodbPoolSize: pulumi.decodeOptionalInput(
        map['autodbPoolSize'],
        pulumi.decodeInt,
      ),
      ignoreStartupParameters: pulumi.decodeOptionalInput(
        map['ignoreStartupParameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minPoolSize: pulumi.decodeOptionalInput(
        map['minPoolSize'],
        pulumi.decodeInt,
      ),
      serverIdleTimeout: pulumi.decodeOptionalInput(
        map['serverIdleTimeout'],
        pulumi.decodeInt,
      ),
      serverLifetime: pulumi.decodeOptionalInput(
        map['serverLifetime'],
        pulumi.decodeInt,
      ),
      serverResetQueryAlways: pulumi.decodeOptionalInput(
        map['serverResetQueryAlways'],
        pulumi.decodeBool,
      ),
    );
  }
}
