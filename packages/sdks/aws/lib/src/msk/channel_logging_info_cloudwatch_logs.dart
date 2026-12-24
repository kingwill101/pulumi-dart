// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelLoggingInfoCloudwatchLogs({
  /// Whether the CloudWatch Logs destination is enabled.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<bool> enabled,

  /// Name of the CloudWatch log group that receives the logs.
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
