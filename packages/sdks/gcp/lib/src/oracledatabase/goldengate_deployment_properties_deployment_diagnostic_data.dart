// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesDeploymentDiagnosticData({
  /// (Output)
  /// The bucket name.
  final pulumi.Input<String?>? bucket,

  /// (Output)
  /// The time diagnostic end.
  final pulumi.Input<String?>? diagnosticEndTime,

  /// (Output)
  /// The time diagnostic start.
  final pulumi.Input<String?>? diagnosticStartTime,

  /// (Output)
  /// The diagnostic state.
  /// Possible values:
  /// IN_PROGRESS
  /// SUCCEEDED
  /// FAILED
  final pulumi.Input<String?>? diagnosticState,

  /// (Output)
  /// The namespace name.
  final pulumi.Input<String?>? namespace,

  /// (Output)
  /// The object name.
  ///
  /// &lt;a name="nestedPropertiesIngressIps"&gt;&lt;/a&gt;The `ingressIps` block contains:
  final pulumi.Input<String?>? object_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'diagnosticEndTime': ?diagnosticEndTime,
      'diagnosticStartTime': ?diagnosticStartTime,
      'diagnosticState': ?diagnosticState,
      'namespace': ?namespace,
      'object': ?object_,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      diagnosticEndTime: pulumi.decodeOptionalInput(
        map['diagnosticEndTime'],
        pulumi.decodeString,
      ),
      diagnosticStartTime: pulumi.decodeOptionalInput(
        map['diagnosticStartTime'],
        pulumi.decodeString,
      ),
      diagnosticState: pulumi.decodeOptionalInput(
        map['diagnosticState'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      object_: pulumi.decodeOptionalInput(map['object'], pulumi.decodeString),
    );
  }
}
