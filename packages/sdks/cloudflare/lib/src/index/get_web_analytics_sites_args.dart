// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_web_analytics_sites_get_web_analytics_sites_args_doc}
/// Arguments for getWebAnalyticsSites.
/// {@endtemplate}
/// {@macro pulumi_index_get_web_analytics_sites_get_web_analytics_sites_args_doc}
class const GetWebAnalyticsSitesArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// The property used to sort the list of results.
  /// Available values: "host", "created".
  final pulumi.Input<String?>? orderBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'orderBy': ?orderBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
    );
  }
}
