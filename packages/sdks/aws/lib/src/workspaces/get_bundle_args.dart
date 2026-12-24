// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_workspaces_get_bundle_get_bundle_args_doc}
/// Arguments for getBundle.
/// {@endtemplate}
/// {@macro pulumi_workspaces_get_bundle_get_bundle_args_doc}
class const GetBundleArgs({
  /// ID of the bundle.
  final pulumi.Input<String?>? bundleId,

  /// Name of the bundle. You cannot combine this parameter with `bundleId`.
  final pulumi.Input<String?>? name,

  /// Owner of the bundles. You have to leave it blank for own bundles. You cannot combine this parameter with `bundleId`.
  final pulumi.Input<String?>? owner,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundleId': ?bundleId,
      'name': ?name,
      'owner': ?owner,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
