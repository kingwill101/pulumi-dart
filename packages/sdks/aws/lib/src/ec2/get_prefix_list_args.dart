// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_prefix_list_filter.dart';

/// {@template pulumi_ec2_get_prefix_list_get_prefix_list_args_doc}
/// Arguments for getPrefixList.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_prefix_list_get_prefix_list_args_doc}
class const GetPrefixListArgs({
  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetPrefixListFilter>?>? filters,

  /// Name of the prefix list to select.
  final pulumi.Input<String?>? name,

  /// ID of the prefix list to select.
  final pulumi.Input<String?>? prefixListId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPrefixListFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetPrefixListFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'prefixListId': ?prefixListId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetPrefixListFilter.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      prefixListId: pulumi.decodeOptionalInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
