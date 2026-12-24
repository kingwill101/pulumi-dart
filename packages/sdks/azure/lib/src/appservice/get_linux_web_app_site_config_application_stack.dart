// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxWebAppSiteConfigApplicationStack({
  /// The docker image, including tag, used by this Linux Web App.
  required final pulumi.Input<String> dockerImageName,

  /// The User Name to use for authentication against the registry to pull the image.
  required final pulumi.Input<String> dockerRegistryPassword,

  /// The URL of the container registry where the `dockerImageName` is located.
  required final pulumi.Input<String> dockerRegistryUrl,

  /// The User Name to use for authentication against the registry to pull the image.
  required final pulumi.Input<String> dockerRegistryUsername,

  /// The version of .NET in use.
  required final pulumi.Input<String> dotnetVersion,
  required final pulumi.Input<String> goVersion,

  /// The Java server type.
  required final pulumi.Input<String> javaServer,

  /// The Version of the `javaServer` in use.
  required final pulumi.Input<String> javaServerVersion,

  /// The Version of Java in use.
  required final pulumi.Input<String> javaVersion,

  /// The version of Node in use.
  required final pulumi.Input<String> nodeVersion,

  /// The version of PHP in use.
  required final pulumi.Input<String> phpVersion,

  /// The version of Python in use.
  required final pulumi.Input<String> pythonVersion,

  /// The version of Ruby in use.
  required final pulumi.Input<String> rubyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerImageName': dockerImageName,
      'dockerRegistryPassword': dockerRegistryPassword,
      'dockerRegistryUrl': dockerRegistryUrl,
      'dockerRegistryUsername': dockerRegistryUsername,
      'dotnetVersion': dotnetVersion,
      'goVersion': goVersion,
      'javaServer': javaServer,
      'javaServerVersion': javaServerVersion,
      'javaVersion': javaVersion,
      'nodeVersion': nodeVersion,
      'phpVersion': phpVersion,
      'pythonVersion': pythonVersion,
      'rubyVersion': rubyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      dotnetVersion: pulumi.decodeInput(
        map['dotnetVersion'],
        pulumi.decodeString,
      ),
      goVersion: pulumi.decodeInput(map['goVersion'], pulumi.decodeString),
      javaServer: pulumi.decodeInput(map['javaServer'], pulumi.decodeString),
      javaServerVersion: pulumi.decodeInput(
        map['javaServerVersion'],
        pulumi.decodeString,
      ),
      javaVersion: pulumi.decodeInput(map['javaVersion'], pulumi.decodeString),
      nodeVersion: pulumi.decodeInput(map['nodeVersion'], pulumi.decodeString),
      phpVersion: pulumi.decodeInput(map['phpVersion'], pulumi.decodeString),
      pythonVersion: pulumi.decodeInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      rubyVersion: pulumi.decodeInput(map['rubyVersion'], pulumi.decodeString),
    );
  }
}
