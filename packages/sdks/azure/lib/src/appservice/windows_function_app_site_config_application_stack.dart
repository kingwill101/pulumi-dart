// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSiteConfigApplicationStack({
  /// The version of .NET to use. Possible values include `v3.0`, `v4.0` `v6.0`, `v7.0`, `v8.0`, `v9.0` and `v10.0`. Defaults to `v4.0`.
  final pulumi.Input<String?>? dotnetVersion,

  /// The Version of Java to use. Supported versions include `1.8`, `11`, `17`, `21`, `25` (In-Preview).
  final pulumi.Input<String?>? javaVersion,

  /// The version of Node to run. Possible values include `~12`, `~14`, `~16`, `~18` `~20`, `~22` and `~24`.
  final pulumi.Input<String?>? nodeVersion,

  /// The version of PowerShell Core to run. Possible values are `7`, `7.2`, `7.4`, and `7.6`.
  ///
  /// &gt; **Note:** A value of `7` will provide the latest stable version. `7.2` is in preview at the time of writing.
  final pulumi.Input<String?>? powershellCoreVersion,

  /// Should the Windows Function App use a custom runtime?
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
