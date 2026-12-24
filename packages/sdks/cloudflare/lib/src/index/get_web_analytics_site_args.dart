// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_web_analytics_site_filter.dart';

/// {@template pulumi_index_get_web_analytics_site_get_web_analytics_site_args_doc}
/// Arguments for getWebAnalyticsSite.
/// {@endtemplate}
/// {@macro pulumi_index_get_web_analytics_site_get_web_analytics_site_args_doc}
class const GetWebAnalyticsSiteArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<GetWebAnalyticsSiteFilter?>? filter,

  /// Identifier.
  final pulumi.Input<String?>? siteId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetWebAnalyticsSiteFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'siteId': ?siteId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetWebAnalyticsSiteFilter.fromMap,
      ),
      siteId: pulumi.decodeOptionalInput(map['siteId'], pulumi.decodeString),
    );
  }
}
