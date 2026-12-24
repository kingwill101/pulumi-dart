// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_get_draft_package_path_args_doc}
/// Arguments for getDraftPackagePath.
/// {@endtemplate}
/// {@macro pulumi_testbase_get_draft_package_path_args_doc}
class const GetDraftPackagePathArgs({
  /// The resource name of the Test Base Draft Package.
  required final pulumi.Input<String> draftPackageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'draftPackageName': draftPackageName,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      draftPackageName: pulumi.decodeInput(
        map['draftPackageName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      testBaseAccountName: pulumi.decodeInput(
        map['testBaseAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
