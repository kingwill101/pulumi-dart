// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LustreFileSystemLogConfiguration({
  /// ARN that specifies the destination of the logs. The name of the Amazon CloudWatch Logs log group must begin with the `/aws/fsx` prefix. If you do not provide a destination, Amazon FSx will create and use a log stream in the CloudWatch Logs `/aws/fsx/lustre` log group.
  final pulumi.Input<String?>? destination,

  /// Data repository events logged by Amazon FSx. Valid values are `WARN_ONLY`, `ERROR_ONLY`, `WARN_ERROR`, and `DISABLED`. Default value is `DISABLED`.
  final pulumi.Input<String?>? level,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'destination': ?destination, 'level': ?level};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeString),
    );
  }
}
