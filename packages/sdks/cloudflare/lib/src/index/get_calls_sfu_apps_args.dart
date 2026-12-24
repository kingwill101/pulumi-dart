// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_calls_sfu_apps_get_calls_sfu_apps_args_doc}
/// Arguments for getCallsSfuApps.
/// {@endtemplate}
/// {@macro pulumi_index_get_calls_sfu_apps_get_calls_sfu_apps_args_doc}
class const GetCallsSfuAppsArgs({
  /// The account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'maxItems': ?maxItems};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}
