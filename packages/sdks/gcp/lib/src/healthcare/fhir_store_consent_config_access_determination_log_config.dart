// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FhirStoreConsentConfigAccessDeterminationLogConfig({
  /// Controls the amount of detail to include as part of the audit logs.
  /// Default value is `MINIMUM`.
  /// Possible values are: `LOG_LEVEL_UNSPECIFIED`, `DISABLED`, `MINIMUM`, `VERBOSE`.
  final pulumi.Input<String?>? logLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logLevel': ?logLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logLevel: pulumi.decodeOptionalInput(
        map['logLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
