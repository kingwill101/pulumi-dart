// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExpressGatewayServicePrimaryContainerRepositoryCredentials({
  /// ARN of the AWS Systems Manager parameter containing the repository credentials.
  required final pulumi.Input<String> credentialsParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'credentialsParameter': credentialsParameter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsParameter: pulumi.decodeInput(
        map['credentialsParameter'],
        pulumi.decodeString,
      ),
    );
  }
}
