// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SkaffoldSupportedCondition contains information about when support for the release's version of skaffold ends.
class const SkaffoldSupportedConditionResponse({
  /// The time at which this release's version of skaffold will enter maintenance mode.
  required final pulumi.Input<String> maintenanceModeTime,

  /// The skaffold support state for this release's version of skaffold.
  required final pulumi.Input<String> skaffoldSupportState,

  /// True if the version of skaffold used by this release is supported.
  required final pulumi.Input<bool> status,

  /// The time at which this release's version of skaffold will no longer be supported.
  required final pulumi.Input<String> supportExpirationTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maintenanceModeTime': maintenanceModeTime,
      'skaffoldSupportState': skaffoldSupportState,
      'status': status,
      'supportExpirationTime': supportExpirationTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maintenanceModeTime: pulumi.decodeInput(
        map['maintenanceModeTime'],
        pulumi.decodeString,
      ),
      skaffoldSupportState: pulumi.decodeInput(
        map['skaffoldSupportState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeBool),
      supportExpirationTime: pulumi.decodeInput(
        map['supportExpirationTime'],
        pulumi.decodeString,
      ),
    );
  }
}
