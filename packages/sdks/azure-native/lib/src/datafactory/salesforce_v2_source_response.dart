// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A copy activity Salesforce V2 source.
class const SalesforceV2SourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// This property control whether query result contains Deleted objects. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? includeDeletedObjects,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Page size for each http request, too large pageSize will caused timeout, default 300,000. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? pageSize,

  /// Partition option for the SalesforceV2 connector in copy activity, AutoDetect or None. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? partitionOption,

  /// You can only use Salesforce Object Query Language (SOQL) query with limitations. For SOQL limitations, see this article: https://developer.salesforce.com/docs/atlas.en-us.api_asynch.meta/api_asynch/queries.htm#SOQL%20Considerations. If query is not specified, all the data of the Salesforce object specified in ObjectApiName/reportId in dataset will be retrieved. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? query,

  /// Query timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? queryTimeout,

  /// Deprecating, please use 'query' property instead. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sOQLQuery,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Copy source type.
  /// Expected value is 'SalesforceV2Source'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'includeDeletedObjects': ?includeDeletedObjects,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'pageSize': ?pageSize,
      'partitionOption': ?partitionOption,
      'query': ?query,
      'queryTimeout': ?queryTimeout,
      'sOQLQuery': ?sOQLQuery,
      'sourceRetryCount': ?sourceRetryCount,
      'sourceRetryWait': ?sourceRetryWait,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalColumns: pulumi.decodeOptionalInput(
        map['additionalColumns'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      includeDeletedObjects: pulumi.decodeOptionalInput(
        map['includeDeletedObjects'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      pageSize: pulumi.decodeOptionalInput(map['pageSize'], (value) => value),
      partitionOption: pulumi.decodeOptionalInput(
        map['partitionOption'],
        (value) => value,
      ),
      query: pulumi.decodeOptionalInput(map['query'], (value) => value),
      queryTimeout: pulumi.decodeOptionalInput(
        map['queryTimeout'],
        (value) => value,
      ),
      sOQLQuery: pulumi.decodeOptionalInput(map['sOQLQuery'], (value) => value),
      sourceRetryCount: pulumi.decodeOptionalInput(
        map['sourceRetryCount'],
        (value) => value,
      ),
      sourceRetryWait: pulumi.decodeOptionalInput(
        map['sourceRetryWait'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
