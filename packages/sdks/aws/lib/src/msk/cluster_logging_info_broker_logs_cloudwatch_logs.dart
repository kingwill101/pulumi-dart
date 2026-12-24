// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterLoggingInfoBrokerLogsCloudwatchLogs({
  /// Whether to enable or disable streaming broker logs to CloudWatch Logs.
  required final pulumi.Input<bool> enabled,

  /// Name of the CloudWatch Log Group to deliver logs to.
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
