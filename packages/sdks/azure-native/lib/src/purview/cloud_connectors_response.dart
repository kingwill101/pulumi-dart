// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// External Cloud Service connectors
class const CloudConnectorsResponse({
  /// AWS external identifier.
  /// Configured in AWS to allow use of the role arn used for scanning
  required final pulumi.Input<String> awsExternalId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'awsExternalId': awsExternalId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsExternalId: pulumi.decodeInput(
        map['awsExternalId'],
        pulumi.decodeString,
      ),
    );
  }
}
