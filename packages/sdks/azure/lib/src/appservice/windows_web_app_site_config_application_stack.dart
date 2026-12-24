// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSiteConfigApplicationStack({
  /// The Application Stack for the Windows Web App. Possible values include `dotnet`, `dotnetcore`, `node`, `python`, `php`, and `java`.
  ///
  /// &gt; **Note:** Whilst this property is Optional omitting it can cause unexpected behaviour, in particular for display of settings in the Azure Portal.
  ///
  /// &gt; **Note:** Windows Web apps can configure multiple `appStack` properties, it is recommended to always configure this `Optional` value and set it to the primary application stack of your app to ensure correct operation of this resource and display the correct metadata in the Azure Portal.
  final pulumi.Input<String?>? currentStack,

  /// The docker image, including tag, to be used. e.g. `azure-app-service/windows/parkingpage:latest`.
  final pulumi.Input<String?>? dockerImageName,

  /// The User Name to use for authentication against the registry to pull the image.
  ///
  /// &gt; **Note:** `dockerRegistryUrl`, `dockerRegistryUsername`, and `dockerRegistryPassword` replace the use of the `appSettings` values of `DOCKER_REGISTRY_SERVER_URL`, `DOCKER_REGISTRY_SERVER_USERNAME` and `DOCKER_REGISTRY_SERVER_PASSWORD` respectively, these values will be managed by the provider and should not be specified in the `appSettings` map.
  final pulumi.Input<String?>? dockerRegistryPassword,

  /// The URL of the container registry where the `dockerImageName` is located. e.g. `https://index.docker.io` or `https://mcr.microsoft.com`. This value is required with `dockerImageName`.
  final pulumi.Input<String?>? dockerRegistryUrl,

  /// The User Name to use for authentication against the registry to pull the image.
  final pulumi.Input<String?>? dockerRegistryUsername,

  /// The version of .NET to use when `currentStack` is set to `dotnetcore`. Possible values include `v4.0`.
  final pulumi.Input<String?>? dotnetCoreVersion,

  /// The version of .NET to use when `currentStack` is set to `dotnet`. Possible values include `v2.0`,`v3.0`, `v4.0`, `v5.0`, `v6.0`, `v7.0`, `v8.0`, `v9.0` and `v10.0`.
  ///
  /// &gt; **Note:** The Portal displayed values and the actual underlying API values differ for this setting, as follows:
  /// Portal Value | API value
  /// :--|--:
  /// ASP.NET V3.5 | v2.0
  /// ASP.NET V4.8 | v4.0
  /// .NET 6 (LTS) | v6.0
  /// .NET 7 (STS) | v7.0
  /// .NET 8 (LTS) | v8.0
  /// .NET 9 (STS) | v9.0
  /// .NET 10 (LTS) | v10.0
  final pulumi.Input<String?>? dotnetVersion,
  final pulumi.Input<String?>? javaContainer,
  final pulumi.Input<String?>? javaContainerVersion,

  /// Should the Java Embedded Server (Java SE) be used to run the app.
  final pulumi.Input<bool?>? javaEmbeddedServerEnabled,

  /// The version of Java to use when `currentStack` is set to `java`.
  ///
  /// &gt; **Note:** For currently supported versions, please see the official documentation. Some example values include: `1.8`, `1.8.0_322`,  `11`, `11.0.14`, `17`, `17.0.2`, `21` and `25`
  final pulumi.Input<String?>? javaVersion,

  /// The version of node to use when `currentStack` is set to `node`. Possible values are `~12`, `~14`, `~16`, `~18`, `~20` and `~22`.
  ///
  /// &gt; **Note:** This property conflicts with `javaVersion`.
  final pulumi.Input<String?>? nodeVersion,

  /// The version of PHP to use when `currentStack` is set to `php`. Possible values are `7.1`, `7.4` and `Off`.
  ///
  /// &gt; **Note:** The value `Off` is used to signify latest supported by the service.
  final pulumi.Input<String?>? phpVersion,

  /// Specifies whether this is a Python app. Defaults to `false`.
  final pulumi.Input<bool?>? python,

  /// The version of Tomcat the Java App should use. Conflicts with `javaEmbeddedServerEnabled`
  ///
  /// &gt; **Note:** See the official documentation for current supported versions. Some example values include: `10.0`, `10.0.20`.
  final pulumi.Input<String?>? tomcatVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentStack': ?currentStack,
      'dockerImageName': ?dockerImageName,
      'dockerRegistryPassword': ?dockerRegistryPassword,
      'dockerRegistryUrl': ?dockerRegistryUrl,
      'dockerRegistryUsername': ?dockerRegistryUsername,
      'dotnetCoreVersion': ?dotnetCoreVersion,
      'dotnetVersion': ?dotnetVersion,
      'javaContainer': ?javaContainer,
      'javaContainerVersion': ?javaContainerVersion,
      'javaEmbeddedServerEnabled': ?javaEmbeddedServerEnabled,
      'javaVersion': ?javaVersion,
      'nodeVersion': ?nodeVersion,
      'phpVersion': ?phpVersion,
      'python': ?python,
      'tomcatVersion': ?tomcatVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentStack: pulumi.decodeOptionalInput(
        map['currentStack'],
        pulumi.decodeString,
      ),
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
      dotnetCoreVersion: pulumi.decodeOptionalInput(
        map['dotnetCoreVersion'],
        pulumi.decodeString,
      ),
      dotnetVersion: pulumi.decodeOptionalInput(
        map['dotnetVersion'],
        pulumi.decodeString,
      ),
      javaContainer: pulumi.decodeOptionalInput(
        map['javaContainer'],
        pulumi.decodeString,
      ),
      javaContainerVersion: pulumi.decodeOptionalInput(
        map['javaContainerVersion'],
        pulumi.decodeString,
      ),
      javaEmbeddedServerEnabled: pulumi.decodeOptionalInput(
        map['javaEmbeddedServerEnabled'],
        pulumi.decodeBool,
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
      python: pulumi.decodeOptionalInput(map['python'], pulumi.decodeBool),
      tomcatVersion: pulumi.decodeOptionalInput(
        map['tomcatVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
