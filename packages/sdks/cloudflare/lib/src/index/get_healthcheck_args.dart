// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_healthcheck_get_healthcheck_args_doc}
/// Arguments for getHealthcheck.
/// {@endtemplate}
/// {@macro pulumi_index_get_healthcheck_get_healthcheck_args_doc}
class const GetHealthcheckArgs({
  /// Identifier
  required final pulumi.Input<String> healthcheckId,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'healthcheckId': healthcheckId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthcheckId: pulumi.decodeInput(
        map['healthcheckId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
