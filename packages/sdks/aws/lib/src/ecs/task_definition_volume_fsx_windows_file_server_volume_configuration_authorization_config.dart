// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskDefinitionVolumeFsxWindowsFileServerVolumeConfigurationAuthorizationConfig({
  /// Authorization credential option to use. The authorization credential options can be provided using either the ARN of an AWS Secrets Manager secret or AWS Systems Manager Parameter Store parameter. The ARNs refer to the stored credentials.
  required final pulumi.Input<String> credentialsParameter,

  /// Fully qualified domain name hosted by an AWS Directory Service Managed Microsoft AD (Active Directory) or self-hosted AD on Amazon EC2.
  required final pulumi.Input<String> domain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsParameter': credentialsParameter,
      'domain': domain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsParameter: pulumi.decodeInput(
        map['credentialsParameter'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
    );
  }
}
