// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_custom_hostname_binding_custom_hostname_binding_args_doc}
/// The set of arguments for CustomHostnameBinding.
/// {@endtemplate}
/// {@macro pulumi_appservice_custom_hostname_binding_custom_hostname_binding_args_doc}
class const CustomHostnameBindingArgs({
  /// The name of the App Service in which to add the Custom Hostname Binding. Changing this forces a new resource to be created.
  required final pulumi.Input<String> appServiceName,

  /// Specifies the Custom Hostname to use for the App Service, example `www.example.com`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** A CNAME needs to be configured from this Hostname to the Azure Website - otherwise Azure will reject the Hostname Binding.
  required final pulumi.Input<String> hostname,

  /// The name of the resource group in which the App Service exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SSL type. Possible values are `IpBasedEnabled` and `SniEnabled`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sslState,

  /// The SSL certificate thumbprint. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `thumbprint` must be specified when `sslState` is set.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServiceName': appServiceName,
      'hostname': hostname,
      'resourceGroupName': resourceGroupName,
      'sslState': ?sslState,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServiceName: pulumi.decodeInput(
        map['appServiceName'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sslState: pulumi.decodeOptionalInput(
        map['sslState'],
        pulumi.decodeString,
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
