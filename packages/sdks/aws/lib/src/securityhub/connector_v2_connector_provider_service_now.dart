// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorV2ConnectorProviderServiceNow({
  /// Status of the authorization between ServiceNow and the service.
  final pulumi.Input<String?>? authStatus,

  /// Instance name of ServiceNow ITSM.
  required final pulumi.Input<String> instanceName,

  /// ARN of the AWS Secrets Manager secret that contains the ServiceNow credentials.
  required final pulumi.Input<String> secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authStatus': ?authStatus,
      'instanceName': instanceName,
      'secretArn': secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authStatus: pulumi.decodeOptionalInput(
        map['authStatus'],
        pulumi.decodeString,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
    );
  }
}
