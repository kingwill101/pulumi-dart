// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DirectoryActiveDirectoryConfig({
  /// Fully qualified domain name of the AWS Directory Service directory.
  required final pulumi.Input<String> domainName,

  /// ARN of the Secrets Manager secret that contains the credentials for the service account. For more information, see [Service Account Details](https://docs.aws.amazon.com/workspaces/latest/adminguide/pools-service-account-details.html).
  required final pulumi.Input<String> serviceAccountSecretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'serviceAccountSecretArn': serviceAccountSecretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      serviceAccountSecretArn: pulumi.decodeInput(
        map['serviceAccountSecretArn'],
        pulumi.decodeString,
      ),
    );
  }
}
