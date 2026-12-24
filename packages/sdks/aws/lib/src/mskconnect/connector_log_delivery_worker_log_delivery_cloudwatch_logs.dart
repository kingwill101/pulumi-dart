// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorLogDeliveryWorkerLogDeliveryCloudwatchLogs({
  /// Whether log delivery to Amazon CloudWatch Logs is enabled.
  required final pulumi.Input<bool> enabled,

  /// Name of the CloudWatch log group that is the destination for log delivery.
  final pulumi.Input<String?>? logGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'logGroup': ?logGroup};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logGroup: pulumi.decodeOptionalInput(
        map['logGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
