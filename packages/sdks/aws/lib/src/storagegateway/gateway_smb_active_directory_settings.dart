// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GatewaySmbActiveDirectorySettings({
  final pulumi.Input<String?>? activeDirectoryStatus,

  /// List of IPv4 addresses, NetBIOS names, or host names of your domain server.
  /// If you need to specify the port number include it after the colon (“:”). For example, `mydc.mydomain.com:389`.
  final pulumi.Input<List<String>?>? domainControllers,

  /// The name of the domain that you want the gateway to join.
  required final pulumi.Input<String> domainName,

  /// The organizational unit (OU) is a container in an Active Directory that can hold users, groups,
  /// computers, and other OUs and this parameter specifies the OU that the gateway will join within the AD domain.
  final pulumi.Input<String?>? organizationalUnit,

  /// The password of the user who has permission to add the gateway to the Active Directory domain.
  required final pulumi.Input<String> password,

  /// Specifies the time in seconds, in which the JoinDomain operation must complete. The default is `20` seconds.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// The user name of user who has permission to add the gateway to the Active Directory domain.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryStatus': ?activeDirectoryStatus,
      'domainControllers': ?domainControllers,
      'domainName': domainName,
      'organizationalUnit': ?organizationalUnit,
      'password': password,
      'timeoutInSeconds': ?timeoutInSeconds,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryStatus: pulumi.decodeOptionalInput(
        map['activeDirectoryStatus'],
        pulumi.decodeString,
      ),
      domainControllers: pulumi.decodeOptionalInput(
        map['domainControllers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      organizationalUnit: pulumi.decodeOptionalInput(
        map['organizationalUnit'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
