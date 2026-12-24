// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContinuousDeploymentPolicyTrafficConfigSingleWeightConfigSessionStickinessConfig({
  /// The amount of time in seconds after which sessions will cease if no requests are received. Valid values are `300` - `3600` (5–60 minutes). The value must be less than or equal to `maximumTtl`.
  required final pulumi.Input<int> idleTtl,

  /// The maximum amount of time in seconds to consider requests from the viewer as being part of the same session. Valid values are `300` - `3600` (5–60 minutes). The value must be greater than or equal to `idleTtl`.
  required final pulumi.Input<int> maximumTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idleTtl': idleTtl, 'maximumTtl': maximumTtl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idleTtl: pulumi.decodeInput(map['idleTtl'], pulumi.decodeInt),
      maximumTtl: pulumi.decodeInput(map['maximumTtl'], pulumi.decodeInt),
    );
  }
}
