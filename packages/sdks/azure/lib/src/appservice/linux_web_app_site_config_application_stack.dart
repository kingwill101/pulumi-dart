// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinuxWebAppSiteConfigApplicationStack({
  /// The docker image, including tag, to be used. e.g. `appsvc/staticsite:latest`.
  final pulumi.Input<String?>? dockerImageName,

  /// The User Name to use for authentication against the registry to pull the image.
  ///
  /// &gt; **Note:** `dockerRegistryUrl`, `dockerRegistryUsername`, and `dockerRegistryPassword` replace the use of the `appSettings` values of `DOCKER_REGISTRY_SERVER_URL`, `DOCKER_REGISTRY_SERVER_USERNAME` and `DOCKER_REGISTRY_SERVER_PASSWORD` respectively, these values will be managed by the provider and should not be specified in the `appSettings` map.
  final pulumi.Input<String?>? dockerRegistryPassword,

  /// The URL of the container registry where the `dockerImageName` is located. e.g. `https://index.docker.io` or `https://mcr.microsoft.com`. This value is required with `dockerImageName`.
  final pulumi.Input<String?>? dockerRegistryUrl,

  /// The User Name to use for authentication against the registry to pull the image.
  final pulumi.Input<String?>? dockerRegistryUsername,

  /// The version of .NET to use. Possible values include `3.1`, `5.0`, `6.0`, `7.0`, `8.0`, `9.0`and `10.0`.
  final pulumi.Input<String?>? dotnetVersion,

  /// The version of Go to use. Possible values include `1.18`, and `1.19`.
  final pulumi.Input<String?>? goVersion,

  /// The Java server type. Possible values include `JAVA`, `TOMCAT`, and `JBOSSEAP`.
  ///
  /// &gt; **Note:** `JBOSSEAP` requires a Premium Service Plan SKU to be a valid option.
  final pulumi.Input<String?>? javaServer,

  /// The Version of the `javaServer` to use.
  final pulumi.Input<String?>? javaServerVersion,

  /// The Version of Java to use. Possible values include `8`, `11`, `17`, `21` and `25`.
  ///
  /// &gt; **Note:** The valid version combinations for `javaVersion`, `javaServer` and `javaServerVersion` can be checked from the command line via `az webapp list-runtimes --os-type linux`.
  ///
  /// &gt; **Note:** `javaServer`, `javaServerVersion`, and `javaVersion` must all be specified if building a java app
  final pulumi.Input<String?>? javaVersion,

  /// The version of Node to run. Possible values include `12-lts`, `14-lts`, `16-lts`, `18-lts`, `20-lts`, `22-lts` and `24-lts`. This property conflicts with `javaVersion`.
  ///
  /// &gt; **Note:** 10.x versions have been/are being deprecated so may cease to work for new resources in the future and may be removed from the provider.
  final pulumi.Input<String?>? nodeVersion,

  /// The version of PHP to run. Possible values are `7.4`, `8.0`, `8.1`, `8.2`, `8.3` and `8.4`.
  ///
  /// &gt; **Note:** version `7.4` is deprecated and will be removed from the provider in a future version.
  final pulumi.Input<String?>? phpVersion,

  /// The version of Python to run. Possible values include `3.14`, `3.13`, `3.12`, `3.11`, `3.10`, `3.9`, `3.8` and `3.7`.
  final pulumi.Input<String?>? pythonVersion,

  /// The version of Ruby to run. Possible values include `2.6` and `2.7`.
  final pulumi.Input<String?>? rubyVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerImageName': ?dockerImageName,
      'dockerRegistryPassword': ?dockerRegistryPassword,
      'dockerRegistryUrl': ?dockerRegistryUrl,
      'dockerRegistryUsername': ?dockerRegistryUsername,
      'dotnetVersion': ?dotnetVersion,
      'goVersion': ?goVersion,
      'javaServer': ?javaServer,
      'javaServerVersion': ?javaServerVersion,
      'javaVersion': ?javaVersion,
      'nodeVersion': ?nodeVersion,
      'phpVersion': ?phpVersion,
      'pythonVersion': ?pythonVersion,
      'rubyVersion': ?rubyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockerImageName: pulumi.decodeOptionalInput(
        map['dockerImageName'],
        pulumi.decodeString,
      ),
      dockerRegistryPassword: pulumi.decodeOptionalInput(
        map['dockerRegistryPassword'],
        pulumi.decodeString,
      ),
      dockerRegistryUrl: pulumi.decodeOptionalInput(
        map['dockerRegistryUrl'],
        pulumi.decodeString,
      ),
      dockerRegistryUsername: pulumi.decodeOptionalInput(
        map['dockerRegistryUsername'],
        pulumi.decodeString,
      ),
      dotnetVersion: pulumi.decodeOptionalInput(
        map['dotnetVersion'],
        pulumi.decodeString,
      ),
      goVersion: pulumi.decodeOptionalInput(
        map['goVersion'],
        pulumi.decodeString,
      ),
      javaServer: pulumi.decodeOptionalInput(
        map['javaServer'],
        pulumi.decodeString,
      ),
      javaServerVersion: pulumi.decodeOptionalInput(
        map['javaServerVersion'],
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
      phpVersion: pulumi.decodeOptionalInput(
        map['phpVersion'],
        pulumi.decodeString,
      ),
      pythonVersion: pulumi.decodeOptionalInput(
        map['pythonVersion'],
        pulumi.decodeString,
      ),
      rubyVersion: pulumi.decodeOptionalInput(
        map['rubyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
