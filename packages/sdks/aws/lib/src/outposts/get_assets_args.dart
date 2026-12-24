// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_outposts_get_assets_get_assets_args_doc}
/// Arguments for getAssets.
/// {@endtemplate}
/// {@macro pulumi_outposts_get_assets_get_assets_args_doc}
class const GetAssetsArgs({
  /// Outpost ARN.
  required final pulumi.Input<String> arn,

  /// Filters by list of Host IDs of a Dedicated Host.
  final pulumi.Input<List<String>?>? hostIdFilters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Filters by list of state status. Valid values: "ACTIVE", "RETIRING".
  final pulumi.Input<List<String>?>? statusIdFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'hostIdFilters': ?hostIdFilters,
      'region': ?region,
      'statusIdFilters': ?statusIdFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      hostIdFilters: pulumi.decodeOptionalInput(
        map['hostIdFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      statusIdFilters: pulumi.decodeOptionalInput(
        map['statusIdFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
