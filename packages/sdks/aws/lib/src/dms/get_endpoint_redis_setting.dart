// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointRedisSetting({
  required final pulumi.Input<String> authPassword,
  required final pulumi.Input<String> authType,
  required final pulumi.Input<String> authUserName,
  required final pulumi.Input<int> port,
  required final pulumi.Input<String> serverName,
  required final pulumi.Input<String> sslCaCertificateArn,
  required final pulumi.Input<String> sslSecurityProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authPassword': authPassword,
      'authType': authType,
      'authUserName': authUserName,
      'port': port,
      'serverName': serverName,
      'sslCaCertificateArn': sslCaCertificateArn,
      'sslSecurityProtocol': sslSecurityProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authPassword: pulumi.decodeInput(
        map['authPassword'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      authUserName: pulumi.decodeInput(
        map['authUserName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      sslCaCertificateArn: pulumi.decodeInput(
        map['sslCaCertificateArn'],
        pulumi.decodeString,
      ),
      sslSecurityProtocol: pulumi.decodeInput(
        map['sslSecurityProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
