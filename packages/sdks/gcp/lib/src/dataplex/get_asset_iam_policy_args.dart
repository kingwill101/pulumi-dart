// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_get_asset_iam_policy_get_asset_iam_policy_args_doc}
/// Arguments for getAssetIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataplex_get_asset_iam_policy_get_asset_iam_policy_args_doc}
class const GetAssetIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> asset,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> dataplexZone,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> lake,

  /// Used to find the parent resource to bind the IAM policy to. If not specified,
  /// the value will be parsed from the identifier of the parent resource. If no location is provided in the parent identifier and no
  /// location is specified, it is taken from the provider configuration.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asset': asset,
      'dataplexZone': dataplexZone,
      'lake': lake,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asset: pulumi.decodeInput(map['asset'], pulumi.decodeString),
      dataplexZone: pulumi.decodeInput(
        map['dataplexZone'],
        pulumi.decodeString,
      ),
      lake: pulumi.decodeInput(map['lake'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
