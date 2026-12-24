// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamMskSourceConfigurationAuthenticationConfiguration({
  /// Type of connectivity used to access the Amazon MSK cluster. Valid values: `PUBLIC`, `PRIVATE`.
  required final pulumi.Input<String> connectivity,

  /// ARN of the role used to access the Amazon MSK cluster.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'connectivity': connectivity, 'roleArn': roleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivity: pulumi.decodeInput(
        map['connectivity'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
