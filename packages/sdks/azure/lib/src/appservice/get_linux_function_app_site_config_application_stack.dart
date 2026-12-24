// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_function_app_site_config_application_stack_docker.dart';

class const GetLinuxFunctionAppSiteConfigApplicationStack({
  /// One or more `docker` blocks as defined below.
  required final pulumi.Input<
    List<GetLinuxFunctionAppSiteConfigApplicationStackDocker>
  >
  dockers,

  /// The version of .NET used.
  required final pulumi.Input<String> dotnetVersion,

  /// The Version of Java used.
  required final pulumi.Input<String> javaVersion,

  /// The version of Node used.
  required final pulumi.Input<String> nodeVersion,

  /// The version of PowerShell Core used.
  required final pulumi.Input<String> powershellCoreVersion,

  /// The version of Python used.
  required final pulumi.Input<String> pythonVersion,

  /// Does the Linux Function App use a custom runtime?
  required final pulumi.Input<bool> useCustomRuntime,
  required final pulumi.Input<bool> useDotnetIsolatedRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockers':
          pulumi.Input.mapInputValue<
            List<GetLinuxFunctionAppSiteConfigApplicationStackDocker>,
            List<Map<String, dynamic>>
          >(
            dockers,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxFunctionAppSiteConfigApplicationStackDocker,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dotnetVersion': dotnetVersion,
      'javaVersion': javaVersion,
      'nodeVersion': nodeVersion,
      'powershellCoreVersion': powershellCoreVersion,
      'pythonVersion': pythonVersion,
      'useCustomRuntime': useCustomRuntime,
      'useDotnetIsolatedRuntime': useDotnetIsolatedRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockers: pulumi.decodeInput(
        map['dockers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxFunctionAppSiteConfigApplicationStackDocker.fromMap,
        ),
      ),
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
      pythonVersion: pulumi.decodeInput(
        map['pythonVersion'],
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
