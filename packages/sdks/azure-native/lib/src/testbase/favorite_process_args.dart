// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_testbase_favorite_process_args_doc}
/// The set of arguments for FavoriteProcess.
/// {@endtemplate}
/// {@macro pulumi_testbase_favorite_process_args_doc}
class const FavoriteProcessArgs({
  /// The actual name of the favorite process. It will be equal to resource name except for the scenario that the process name contains characters that are not allowed in the resource name.
  required final pulumi.Input<String> actualProcessName,

  /// The resource name of a favorite process in a package. If the process name contains characters that are not allowed in Azure Resource Name, we use 'actualProcessName' in request body to submit the name.
  final pulumi.Input<String?>? favoriteProcessResourceName,

  /// The resource name of the Test Base Package.
  required final pulumi.Input<String> packageName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource name of the Test Base Account.
  required final pulumi.Input<String> testBaseAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actualProcessName': actualProcessName,
      'favoriteProcessResourceName': ?favoriteProcessResourceName,
      'packageName': packageName,
      'resourceGroupName': resourceGroupName,
      'testBaseAccountName': testBaseAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actualProcessName: pulumi.decodeInput(
        map['actualProcessName'],
        pulumi.decodeString,
      ),
      favoriteProcessResourceName: pulumi.decodeOptionalInput(
        map['favoriteProcessResourceName'],
        pulumi.decodeString,
      ),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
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
