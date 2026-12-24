// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_function_app_slot_site_config_application_stack_docker.dart';

class const LinuxFunctionAppSlotSiteConfigApplicationStack({
  /// a `docker` block as detailed below.
  final pulumi.Input<
    List<LinuxFunctionAppSlotSiteConfigApplicationStackDocker>?
  >?
  dockers,

  /// The version of .Net. Possible values are `3.1`, `6.0`, `7.0`, `8.0`, `9.0` and `10.0`.
  final pulumi.Input<String?>? dotnetVersion,

  /// The version of Java to use. Possible values are `8`, `11`, `17` and `21`.
  final pulumi.Input<String?>? javaVersion,

  /// The version of Node to use. Possible values include `12`, `14`, `16`, `18`, `20`, `22` and `24`.
  final pulumi.Input<String?>? nodeVersion,

  /// The version of PowerShell Core to use. Possibles values are `7` , `7.2`, and `7.4`.
  final pulumi.Input<String?>? powershellCoreVersion,

  /// The version of Python to use. Possible values are `3.14`, `3.13`, `3.12`, `3.11`, `3.10`, `3.9`, `3.8` and `3.7`.
  final pulumi.Input<String?>? pythonVersion,

  /// Should the Linux Function App use a custom runtime?
  final pulumi.Input<bool?>? useCustomRuntime,

  /// Should the DotNet process use an isolated runtime. Defaults to `false`.
  final pulumi.Input<bool?>? useDotnetIsolatedRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockers':
          ?pulumi.Input.mapOptionalInputValue<
            List<LinuxFunctionAppSlotSiteConfigApplicationStackDocker>,
            List<Map<String, dynamic>>
          >(
            dockers,
            (value) =>
                pulumi.Input.encodeList<
                  LinuxFunctionAppSlotSiteConfigApplicationStackDocker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dotnetVersion': ?dotnetVersion,
      'javaVersion': ?javaVersion,
      'nodeVersion': ?nodeVersion,
      'powershellCoreVersion': ?powershellCoreVersion,
      'pythonVersion': ?pythonVersion,
      'useCustomRuntime': ?useCustomRuntime,
      'useDotnetIsolatedRuntime': ?useDotnetIsolatedRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockers: pulumi.decodeOptionalInput(
        map['dockers'],
        (value) => pulumi.decodeObjectList(
          value,
          LinuxFunctionAppSlotSiteConfigApplicationStackDocker.fromMap,
        ),
      ),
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
      pythonVersion: pulumi.decodeOptionalInput(
        map['pythonVersion'],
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
