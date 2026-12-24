// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppSiteConfigApplicationStack({
  /// The version of .Net to use.
  required final pulumi.Input<String> dotnetVersion,

  /// The version of Java to use.
  required final pulumi.Input<String> javaVersion,

  /// The version of Node to use.
  required final pulumi.Input<String> nodeVersion,

  /// The version of PowerShell Core to use.
  required final pulumi.Input<String> powershellCoreVersion,

  /// Is the Windows Function App using a custom runtime?.
  required final pulumi.Input<bool> useCustomRuntime,
  required final pulumi.Input<bool> useDotnetIsolatedRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dotnetVersion': dotnetVersion,
      'javaVersion': javaVersion,
      'nodeVersion': nodeVersion,
      'powershellCoreVersion': powershellCoreVersion,
      'useCustomRuntime': useCustomRuntime,
      'useDotnetIsolatedRuntime': useDotnetIsolatedRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dotnetVersion: pulumi.decodeInput(
        map['dotnetVersion'],
        pulumi.decodeString,
      ),
      javaVersion: pulumi.decodeInput(map['javaVersion'], pulumi.decodeString),
      nodeVersion: pulumi.decodeInput(map['nodeVersion'], pulumi.decodeString),
      powershellCoreVersion: pulumi.decodeInput(
        map['powershellCoreVersion'],
        pulumi.decodeString,
      ),
      useCustomRuntime: pulumi.decodeInput(
        map['useCustomRuntime'],
        pulumi.decodeBool,
      ),
      useDotnetIsolatedRuntime: pulumi.decodeInput(
        map['useDotnetIsolatedRuntime'],
        pulumi.decodeBool,
      ),
    );
  }
}
