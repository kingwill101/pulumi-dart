// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersDeploymentsResultDeploymentVersion({
  /// Percentage of traffic served by this version.
  required final pulumi.Input<double> percentage,

  /// Identifier of the Worker Version.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'percentage': percentage, 'versionId': versionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeInput(map['percentage'], pulumi.decodeNumber),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
