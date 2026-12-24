// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationSetEventDestinationEventDestinationPinpointDestination({
  /// ARN of the AWS End User Messaging project to send email events to.
  required final pulumi.Input<String> applicationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'applicationArn': applicationArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
