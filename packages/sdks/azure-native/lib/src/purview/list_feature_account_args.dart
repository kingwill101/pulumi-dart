// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_purview_list_feature_account_args_doc}
/// Arguments for listFeatureAccount.
/// {@endtemplate}
/// {@macro pulumi_purview_list_feature_account_args_doc}
class const ListFeatureAccountArgs({
  /// The name of the account.
  required final pulumi.Input<String> accountName,

  /// Set of features
  final pulumi.Input<List<String>?>? features,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'features': ?features,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
