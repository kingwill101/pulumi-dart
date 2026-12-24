// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_share_filter.dart';

/// {@template pulumi_ram_get_resource_share_get_resource_share_args_doc}
/// Arguments for getResourceShare.
/// {@endtemplate}
/// {@macro pulumi_ram_get_resource_share_get_resource_share_args_doc}
class const GetResourceShareArgs({
  /// Filter used to scope the list e.g., by tags. See `filter` Block below.
  final pulumi.Input<List<GetResourceShareFilter>?>? filters,

  /// Name of the resource share to retrieve.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Owner of the resource share. Valid values are `SELF` or `OTHER-ACCOUNTS`.
  required final pulumi.Input<String> resourceOwner,

  /// Status of resource shares to retrieve. Valid values are `PENDING`, `ACTIVE`, `FAILED`, `DELETING`, and `DELETED`.
  final pulumi.Input<String?>? resourceShareStatus,

  /// Tags attached to the resource share.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetResourceShareFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetResourceShareFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'resourceOwner': resourceOwner,
      'resourceShareStatus': ?resourceShareStatus,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourceShareFilter.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceOwner: pulumi.decodeInput(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      resourceShareStatus: pulumi.decodeOptionalInput(
        map['resourceShareStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
