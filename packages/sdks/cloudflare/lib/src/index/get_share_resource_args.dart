// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_resource_filter.dart';

/// {@template pulumi_index_get_share_resource_get_share_resource_args_doc}
/// Arguments for getShareResource.
/// {@endtemplate}
/// {@macro pulumi_index_get_share_resource_get_share_resource_args_doc}
class const GetShareResourceArgs({
  /// Account identifier.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetShareResourceFilter?>? filter,

  /// Share identifier tag.
  required final pulumi.Input<String> shareId,

  /// Share Resource identifier.
  final pulumi.Input<String?>? shareResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetShareResourceFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'shareId': shareId,
      'shareResourceId': ?shareResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetShareResourceFilter.fromMap,
      ),
      shareId: pulumi.decodeInput(map['shareId'], pulumi.decodeString),
      shareResourceId: pulumi.decodeOptionalInput(
        map['shareResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
