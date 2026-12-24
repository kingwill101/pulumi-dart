// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_desktopvirtualization_get_msixpackage_args_doc}
/// Arguments for getMSIXPackage.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_get_msixpackage_args_doc}
class const GetMSIXPackageArgs({
  /// The name of the host pool within the specified resource group
  required final pulumi.Input<String> hostPoolName,

  /// The version specific package full name of the MSIX package within specified hostpool
  required final pulumi.Input<String> msixPackageFullName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostPoolName': hostPoolName,
      'msixPackageFullName': msixPackageFullName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostPoolName: pulumi.decodeInput(
        map['hostPoolName'],
        pulumi.decodeString,
      ),
      msixPackageFullName: pulumi.decodeInput(
        map['msixPackageFullName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
