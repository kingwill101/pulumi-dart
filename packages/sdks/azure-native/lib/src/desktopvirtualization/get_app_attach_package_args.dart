// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_app_attach_package_args_doc}
/// Arguments for getAppAttachPackage.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_app_attach_package_args_doc}
class const GetAppAttachPackageArgs({
  /// The name of the App Attach package
  required final pulumi.Input<String> appAttachPackageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appAttachPackageName': appAttachPackageName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appAttachPackageName: pulumi.decodeInput(
        map['appAttachPackageName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
