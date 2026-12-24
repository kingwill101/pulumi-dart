// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppSiteConfigApplicationStack({
  /// The Current Stack value of the Windows Web App.
  required final pulumi.Input<String> currentStack,

  /// The docker image, including tag, used by this Windows Web App.
  required final pulumi.Input<String> dockerImageName,

  /// The User Name to use for authentication against the registry to pull the image.
  required final pulumi.Input<String> dockerRegistryPassword,

  /// The URL of the container registry where the `dockerImageName` is located.
  required final pulumi.Input<String> dockerRegistryUrl,

  /// The User Name to use for authentication against the registry to pull the image.
  required final pulumi.Input<String> dockerRegistryUsername,
  required final pulumi.Input<String> dotnetCoreVersion,

  /// The version of .NET in use.
  required final pulumi.Input<String> dotnetVersion,

  /// The Java Container in use.
  required final pulumi.Input<String> javaContainer,

  /// The Version of the Java Container in use.
  required final pulumi.Input<String> javaContainerVersion,
  required final pulumi.Input<bool> javaEmbeddedServerEnabled,

  /// The Version of Java in use.
  required final pulumi.Input<String> javaVersion,

  /// The Version of Node in use.
  required final pulumi.Input<String> nodeVersion,

  /// The Version of the PHP in use.
  required final pulumi.Input<String> phpVersion,
  required final pulumi.Input<bool> python,

  /// The Version of Python in use.
  required final pulumi.Input<String> pythonVersion,
  required final pulumi.Input<String> tomcatVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentStack': currentStack,
      'dockerImageName': dockerImageName,
      'dockerRegistryPassword': dockerRegistryPassword,
      'dockerRegistryUrl': dockerRegistryUrl,
      'dockerRegistryUsername': dockerRegistryUsername,
      'dotnetCoreVersion': dotnetCoreVersion,
      'dotnetVersion': dotnetVersion,
      'javaContainer': javaContainer,
      'javaContainerVersion': javaContainerVersion,
      'javaEmbeddedServerEnabled': javaEmbeddedServerEnabled,
      'javaVersion': javaVersion,
      'nodeVersion': nodeVersion,
      'phpVersion': phpVersion,
      'python': python,
      'pythonVersion': pythonVersion,
      'tomcatVersion': tomcatVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentStack: pulumi.decodeInput(
        map['currentStack'],
        pulumi.decodeString,
      ),
      dockerImageName: pulumi.decodeInput(
        map['dockerImageName'],
        pulumi.decodeString,
      ),
      dockerRegistryPassword: pulumi.decodeInput(
        map['dockerRegistryPassword'],
        pulumi.decodeString,
      ),
      dockerRegistryUrl: pulumi.decodeInput(
        map['dockerRegistryUrl'],
        pulumi.decodeString,
      ),
      dockerRegistryUsername: pulumi.decodeInput(
        map['dockerRegistryUsername'],
        pulumi.decodeString,
      ),
      dotnetCoreVersion: pulumi.decodeInput(
        map['dotnetCoreVersion'],
        pulumi.decodeString,
      ),
      dotnetVersion: pulumi.decodeInput(
        map['dotnetVersion'],
        pulumi.decodeString,
      ),
      javaContainer: pulumi.decodeInput(
        map['javaContainer'],
        pulumi.decodeString,
      ),
      javaContainerVersion: pulumi.decodeInput(
        map['javaContainerVersion'],
        pulumi.decodeString,
      ),
      javaEmbeddedServerEnabled: pulumi.decodeInput(
        map['javaEmbeddedServerEnabled'],
        pulumi.decodeBool,
      ),
      javaVersion: pulumi.decodeInput(map['javaVersion'], pulumi.decodeString),
      nodeVersion: pulumi.decodeInput(map['nodeVersion'], pulumi.decodeString),
      phpVersion: pulumi.decodeInput(map['phpVersion'], pulumi.decodeString),
      python: pulumi.decodeInput(map['python'], pulumi.decodeBool),
      pythonVersion: pulumi.decodeInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      tomcatVersion: pulumi.decodeInput(
        map['tomcatVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
