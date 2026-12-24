// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_account_get_regions_get_regions_args_doc}
/// Arguments for getRegions.
/// {@endtemplate}
/// {@macro pulumi_account_get_regions_get_regions_args_doc}
class const GetRegionsArgs({
  /// AWS account ID. Must be a member account in the same organization.
  final pulumi.Input<String?>? accountId,

  /// A list of region opt-in statuses to filter the results. Valid values are `ENABLED`, `ENABLING`, `DISABLING`, `DISABLED`, and `ENABLED_BY_DEFAULT`.
  final pulumi.Input<List<String>?>? regionOptStatusContains,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'regionOptStatusContains': ?regionOptStatusContains,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      regionOptStatusContains: pulumi.decodeOptionalInput(
        map['regionOptStatusContains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
