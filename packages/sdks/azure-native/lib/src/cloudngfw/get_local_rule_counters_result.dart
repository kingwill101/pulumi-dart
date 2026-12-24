// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_seen_data_response.dart';

/// Result data returned by getLocalRuleCounters.
class const GetLocalRuleCountersResult({
  /// apps seen
  final AppSeenDataResponse? appSeen,

  /// firewall name
  final String? firewallName,

  /// hit count
  final int? hitCount,

  /// last updated timestamp
  final String? lastUpdatedTimestamp,

  /// priority number
  final String? priority,

  /// timestamp of request
  final String? requestTimestamp,

  /// rule list name
  final String? ruleListName,

  /// rule name
  final String? ruleName,

  /// rule Stack Name
  final String? ruleStackName,

  /// timestamp of response
  final String? timestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSeen': ?appSeen?.toMap(),
      'firewallName': ?firewallName,
      'hitCount': ?hitCount,
      'lastUpdatedTimestamp': ?lastUpdatedTimestamp,
      'priority': ?priority,
      'requestTimestamp': ?requestTimestamp,
      'ruleListName': ?ruleListName,
      'ruleName': ?ruleName,
      'ruleStackName': ?ruleStackName,
      'timestamp': ?timestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSeen: pulumi.decodeNullableObject(
        map['appSeen'],
        AppSeenDataResponse.fromMap,
      ),
      firewallName: pulumi.decodeOptional(
        map['firewallName'],
        pulumi.decodeString,
      ),
      hitCount: pulumi.decodeOptional(map['hitCount'], pulumi.decodeInt),
      lastUpdatedTimestamp: pulumi.decodeOptional(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeString),
      requestTimestamp: pulumi.decodeOptional(
        map['requestTimestamp'],
        pulumi.decodeString,
      ),
      ruleListName: pulumi.decodeOptional(
        map['ruleListName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptional(map['ruleName'], pulumi.decodeString),
      ruleStackName: pulumi.decodeOptional(
        map['ruleStackName'],
        pulumi.decodeString,
      ),
      timestamp: pulumi.decodeOptional(map['timestamp'], pulumi.decodeString),
    );
  }
}
