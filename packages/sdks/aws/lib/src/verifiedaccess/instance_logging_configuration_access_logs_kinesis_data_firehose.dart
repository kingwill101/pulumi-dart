// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceLoggingConfigurationAccessLogsKinesisDataFirehose({
  /// Name of the delivery stream.
  final pulumi.Input<String?>? deliveryStream,

  /// Whether logging is enabled.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStream': ?deliveryStream,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStream: pulumi.decodeOptionalInput(
        map['deliveryStream'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
