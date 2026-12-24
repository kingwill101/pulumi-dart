// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetastoreServiceTelemetryConfig({
  /// The output format of the Dataproc Metastore service's logs.
  /// Default value is `JSON`.
  /// Possible values are: `LEGACY`, `JSON`.
  final pulumi.Input<String?>? logFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logFormat': ?logFormat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFormat: pulumi.decodeOptionalInput(
        map['logFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
