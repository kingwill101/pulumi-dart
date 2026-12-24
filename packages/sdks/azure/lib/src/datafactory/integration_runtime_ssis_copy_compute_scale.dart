// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisCopyComputeScale({
  /// Specifies the data integration unit number setting reserved for copy activity execution. Supported values are multiples of `4` in range 4-256.
  final pulumi.Input<int?>? dataIntegrationUnit,

  /// Specifies the time to live (in minutes) setting of integration runtime which will execute copy activity. Possible values are at least `5`.
  final pulumi.Input<int?>? timeToLive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataIntegrationUnit': ?dataIntegrationUnit,
      'timeToLive': ?timeToLive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataIntegrationUnit: pulumi.decodeOptionalInput(
        map['dataIntegrationUnit'],
        pulumi.decodeInt,
      ),
      timeToLive: pulumi.decodeOptionalInput(
        map['timeToLive'],
        pulumi.decodeInt,
      ),
    );
  }
}
