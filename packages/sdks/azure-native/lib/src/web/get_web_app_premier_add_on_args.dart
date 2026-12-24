// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_get_web_app_premier_add_on_args_doc}
/// Arguments for getWebAppPremierAddOn.
/// {@endtemplate}
/// {@macro pulumi_web_get_web_app_premier_add_on_args_doc}
class const GetWebAppPremierAddOnArgs({
  /// Name of the app.
  required final pulumi.Input<String> name,

  /// Add-on name.
  required final pulumi.Input<String> premierAddOnName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'premierAddOnName': premierAddOnName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      premierAddOnName: pulumi.decodeInput(
        map['premierAddOnName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
