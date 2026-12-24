// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotSiteConfigApplicationStack({
  /// The version of .Net. Possible values are `v3.0`, `v4.0`, `v6.0`, `v7.0`, `v8.0`, `v9.0` and `v10.0`. Defaults to `v4.0`.
  final pulumi.Input<String?>? dotnetVersion,

  /// The version of Java to use. Possible values are `1.8`, `11`, `17` and `21`.
  final pulumi.Input<String?>? javaVersion,

  /// The version of Node to use. Possible values are `~12`, `~14`, `~16`, `~18`, `~20`, `~22` and `~24`.
  final pulumi.Input<String?>? nodeVersion,

  /// The PowerShell Core version to use. Possible values are `7`, `7.2`, `7.4`, and `7.6`.
  final pulumi.Input<String?>? powershellCoreVersion,

  /// Does the Function App use a custom Application Stack?
  final pulumi.Input<bool?>? useCustomRuntime,

  /// Should the DotNet process use an isolated runtime. Defaults to `false`.
  final pulumi.Input<bool?>? useDotnetIsolatedRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dotnetVersion': ?dotnetVersion,
      'javaVersion': ?javaVersion,
      'nodeVersion': ?nodeVersion,
      'powershellCoreVersion': ?powershellCoreVersion,
      'useCustomRuntime': ?useCustomRuntime,
      'useDotnetIsolatedRuntime': ?useDotnetIsolatedRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dotnetVersion: pulumi.decodeOptionalInput(
        map['dotnetVersion'],
        pulumi.decodeString,
      ),
      javaVersion: pulumi.decodeOptionalInput(
        map['javaVersion'],
        pulumi.decodeString,
      ),
      nodeVersion: pulumi.decodeOptionalInput(
        map['nodeVersion'],
        pulumi.decodeString,
      ),
      powershellCoreVersion: pulumi.decodeOptionalInput(
        map['powershellCoreVersion'],
        pulumi.decodeString,
      ),
      useCustomRuntime: pulumi.decodeOptionalInput(
        map['useCustomRuntime'],
        pulumi.decodeBool,
      ),
      useDotnetIsolatedRuntime: pulumi.decodeOptionalInput(
        map['useDotnetIsolatedRuntime'],
        pulumi.decodeBool,
      ),
    );
  }
}
