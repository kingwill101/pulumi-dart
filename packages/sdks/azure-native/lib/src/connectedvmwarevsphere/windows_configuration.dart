// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the Windows Configuration settings for the virtual machine.
class const WindowsConfiguration({
  /// Sets a value indicating whether auto logon is enabled.
  final pulumi.Input<bool?>? autoLogon,

  /// Sets auto logon count.
  final pulumi.Input<int?>? autoLogonCount,

  /// Sets domain name that vm should join.
  final pulumi.Input<String?>? domainName,

  /// Sets domain user password.
  final pulumi.Input<String?>? domainUserPassword,

  /// Sets domain username.
  final pulumi.Input<String?>? domainUsername,

  /// Sets first logon commands
  final pulumi.Input<List<String>?>? firstLogonCommands,

  /// Sets full name of the owner of the vm.
  final pulumi.Input<String?>? fullName,

  /// Sets org name to which the owner of the vm belongs.
  final pulumi.Input<String?>? orgName,

  /// Sets product id of the vm.
  final pulumi.Input<String?>? productId,

  /// Specifies the time zone of the virtual machine. e.g. "Pacific Standard Time". Time zone name correspond to time zones listed at Microsoft Time Zone name values(https://learn.microsoft.com/en-us/previous-versions/windows/embedded/ms912391(v=winembedded.11)).
  final pulumi.Input<String?>? timeZone,

  /// Sets work group name that vm should join.
  final pulumi.Input<String?>? workGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoLogon': ?autoLogon,
      'autoLogonCount': ?autoLogonCount,
      'domainName': ?domainName,
      'domainUserPassword': ?domainUserPassword,
      'domainUsername': ?domainUsername,
      'firstLogonCommands': ?firstLogonCommands,
      'fullName': ?fullName,
      'orgName': ?orgName,
      'productId': ?productId,
      'timeZone': ?timeZone,
      'workGroupName': ?workGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoLogon: pulumi.decodeOptionalInput(
        map['autoLogon'],
        pulumi.decodeBool,
      ),
      autoLogonCount: pulumi.decodeOptionalInput(
        map['autoLogonCount'],
        pulumi.decodeInt,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      domainUserPassword: pulumi.decodeOptionalInput(
        map['domainUserPassword'],
        pulumi.decodeString,
      ),
      domainUsername: pulumi.decodeOptionalInput(
        map['domainUsername'],
        pulumi.decodeString,
      ),
      firstLogonCommands: pulumi.decodeOptionalInput(
        map['firstLogonCommands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullName: pulumi.decodeOptionalInput(
        map['fullName'],
        pulumi.decodeString,
      ),
      orgName: pulumi.decodeOptionalInput(map['orgName'], pulumi.decodeString),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      workGroupName: pulumi.decodeOptionalInput(
        map['workGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
