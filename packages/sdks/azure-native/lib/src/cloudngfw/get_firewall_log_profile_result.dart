// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_insights_response.dart';
import 'log_destination_response.dart';

/// Result data returned by getFirewallLogProfile.
class const GetFirewallLogProfileResult({
  /// Application Insight details
  final ApplicationInsightsResponse? applicationInsights,

  /// Common destination configurations
  final LogDestinationResponse? commonDestination,

  /// Decrypt destination configurations
  final LogDestinationResponse? decryptLogDestination,

  /// Log option SAME/INDIVIDUAL
  final String? logOption,

  /// One of possible log type
  final String? logType,

  /// Threat destination configurations
  final LogDestinationResponse? threatLogDestination,

  /// Traffic destination configurations
  final LogDestinationResponse? trafficLogDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsights': ?applicationInsights?.toMap(),
      'commonDestination': ?commonDestination?.toMap(),
      'decryptLogDestination': ?decryptLogDestination?.toMap(),
      'logOption': ?logOption,
      'logType': ?logType,
      'threatLogDestination': ?threatLogDestination?.toMap(),
      'trafficLogDestination': ?trafficLogDestination?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsights: pulumi.decodeNullableObject(
        map['applicationInsights'],
        ApplicationInsightsResponse.fromMap,
      ),
      commonDestination: pulumi.decodeNullableObject(
        map['commonDestination'],
        LogDestinationResponse.fromMap,
      ),
      decryptLogDestination: pulumi.decodeNullableObject(
        map['decryptLogDestination'],
        LogDestinationResponse.fromMap,
      ),
      logOption: pulumi.decodeOptional(map['logOption'], pulumi.decodeString),
      logType: pulumi.decodeOptional(map['logType'], pulumi.decodeString),
      threatLogDestination: pulumi.decodeNullableObject(
        map['threatLogDestination'],
        LogDestinationResponse.fromMap,
      ),
      trafficLogDestination: pulumi.decodeNullableObject(
        map['trafficLogDestination'],
        LogDestinationResponse.fromMap,
      ),
    );
  }
}
