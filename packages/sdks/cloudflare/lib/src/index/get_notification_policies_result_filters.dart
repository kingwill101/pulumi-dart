// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetNotificationPoliciesResultFilters {
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> actions;
  /// Used for configuring radar_notification
  final pulumi.Input<List<String>> affectedAsns;
  /// Used for configuring incident_alert
  final pulumi.Input<List<String>> affectedComponents;
  /// Used for configuring radar_notification
  final pulumi.Input<List<String>> affectedLocations;
  /// Used for configuring maintenance*event*notification
  final pulumi.Input<List<String>> airportCodes;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> alertTriggerPreferences;
  /// Usage depends on specific alert type. Takes at most one value, a duration such as `4h`. custom*analytics requires it when alert*trigger*preferences is slo, zscore*spike, zscore*drop or zscore*spike*and*drop. There it must be at most 24h, and for the z-score types at least six times alert*trigger*preferences*short*window.
  final pulumi.Input<List<String>> alertTriggerPreferencesLongWindows;
  /// Usage depends on specific alert type. Takes at most one value, a number as a string.
  final pulumi.Input<List<String>> alertTriggerPreferencesMinimumThresholds;
  /// Used for configuring custom*analytics, which requires it. Takes exactly one value, the operator that compares the result with alert*trigger*preferences*value. It must be `&lt;` unless alert*trigger*preferences is threshold.
  final pulumi.Input<List<String>> alertTriggerPreferencesOperators;
  /// Usage depends on specific alert type. Takes at most one value, a duration such as `5m`. custom*analytics requires it, and it must be at least 1m there. queues*lag_alert requires it, at least 5m.
  final pulumi.Input<List<String>> alertTriggerPreferencesShortWindows;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> alertTriggerPreferencesValues;
  /// Used for configuring magic*endpoint*healthcheck*alert. Takes one or more health check IDs, each a UUID. That alert type requires check*id together with alert*trigger*preferences set to slo, a numeric alert*trigger*preferences_value, and selectors set to failures.
  final pulumi.Input<List<String>> checkIds;
  /// Used for configuring load*balancing*pool*enablement*alert
  final pulumi.Input<List<String>> enableds;
  /// Used for configuring pages*event*alert
  final pulumi.Input<List<String>> environments;
  /// Used for configuring load*balancing*health_alert
  final pulumi.Input<List<String>> eventSources;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> eventTypes;
  /// Used for configuring pages*event*alert
  final pulumi.Input<List<String>> events;
  /// Used for configuring custom*analytics when source is sql*api. Other sources reject it. Takes at most one value, how often the query runs, as a duration in whole seconds such as `5m`. It can't be shorter than the minimum for the query, which is 1m, or 10m for Log Explorer datasets. If it's omitted, the API sets it to that minimum.
  final pulumi.Input<List<String>> executionIntervals;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> groupBies;
  /// Used for configuring health*check*status_notification
  final pulumi.Input<List<String>> healthCheckIds;
  /// Used for configuring incident_alert
  final pulumi.Input<List<String>> incidentImpacts;
  /// Used for configuring stream*live*notifications
  final pulumi.Input<List<String>> inputIds;
  /// Used for configuring security*insights*alert
  final pulumi.Input<List<String>> insightClasses;
  /// Used for configuring billing*usage*alert
  final pulumi.Input<List<String>> limits;
  /// Used for configuring logo*match*alert
  final pulumi.Input<List<String>> logoTags;
  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>> megabitsPerSeconds;
  /// Used for configuring load*balancing*health_alert
  final pulumi.Input<List<String>> newHealths;
  /// Used for configuring tunnel*health*event
  final pulumi.Input<List<String>> newStatuses;
  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>> packetsPerSeconds;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> poolIds;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> popNames;
  /// Used for configuring billing*usage*alert
  final pulumi.Input<List<String>> products;
  /// Used for configuring pages*event*alert
  final pulumi.Input<List<String>> projectIds;
  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>> protocols;
  /// Used for configuring stakeout*saved*query*daily*digest*alert and stakeout*saved*query*immediate_alert, which require it. Takes exactly one value, the saved query ID.
  final pulumi.Input<List<String>> queryIds;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> queryTags;
  /// Used for configuring advanced*ddos*attack*l7*alert
  final pulumi.Input<List<String>> requestsPerSeconds;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> selectors;
  /// Used for configuring clickhouse*alert*fw*ent*anomaly
  final pulumi.Input<List<String>> services;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> slos;
  /// Used for configuring custom_analytics, which requires it. Takes exactly one value, the dataset the alert queries.
  final pulumi.Input<List<String>> sources;
  /// Used for configuring health*check*status_notification
  final pulumi.Input<List<String>> statuses;
  /// Used for configuring advanced*ddos*attack*l7*alert
  final pulumi.Input<List<String>> targetHostnames;
  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>> targetIps;
  /// Used for configuring advanced*ddos*attack*l7*alert
  final pulumi.Input<List<String>> targetZoneNames;
  /// Access service token IDs to include for expiring*service*token_alert. Omit this property to include all current and future service tokens.
  final pulumi.Input<List<String>> tokenIds;
  /// Used for configuring billing*budget*alert. Takes exactly one value, the budget threshold in US dollars, as a string greater than zero.
  final pulumi.Input<List<String>> totalSpendDollars;
  /// Used for configuring traffic*anomalies*alert
  final pulumi.Input<List<String>> trafficExclusions;
  /// Used for configuring tunnel*health*event
  final pulumi.Input<List<String>> tunnelIds;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> tunnelNames;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> types;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> wheres;
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>> zones;

  /// Creates a new [GetNotificationPoliciesResultFilters].
  /// [actions] Usage depends on specific alert type
  /// [affectedAsns] Used for configuring radar_notification
  /// [affectedComponents] Used for configuring incident_alert
  /// [affectedLocations] Used for configuring radar_notification
  /// [airportCodes] Used for configuring maintenance*event*notification
  /// [alertTriggerPreferences] Usage depends on specific alert type
  /// [alertTriggerPreferencesLongWindows] Usage depends on specific alert type. Takes at most one value, a duration such as `4h`. custom*analytics requires it when alert*trigger*preferences is slo, zscore*spike, zscore*drop or zscore*spike*and*drop. There it must be at most 24h, and for the z-score types at least six times alert*trigger*preferences*short*window.
  /// [alertTriggerPreferencesMinimumThresholds] Usage depends on specific alert type. Takes at most one value, a number as a string.
  /// [alertTriggerPreferencesOperators] Used for configuring custom*analytics, which requires it. Takes exactly one value, the operator that compares the result with alert*trigger*preferences*value. It must be `&lt;` unless alert*trigger*preferences is threshold.
  /// [alertTriggerPreferencesShortWindows] Usage depends on specific alert type. Takes at most one value, a duration such as `5m`. custom*analytics requires it, and it must be at least 1m there. queues*lag_alert requires it, at least 5m.
  /// [alertTriggerPreferencesValues] Usage depends on specific alert type
  /// [checkIds] Used for configuring magic*endpoint*healthcheck*alert. Takes one or more health check IDs, each a UUID. That alert type requires check*id together with alert*trigger*preferences set to slo, a numeric alert*trigger*preferences_value, and selectors set to failures.
  /// [enableds] Used for configuring load*balancing*pool*enablement*alert
  /// [environments] Used for configuring pages*event*alert
  /// [eventSources] Used for configuring load*balancing*health_alert
  /// [eventTypes] Usage depends on specific alert type
  /// [events] Used for configuring pages*event*alert
  /// [executionIntervals] Used for configuring custom*analytics when source is sql*api. Other sources reject it. Takes at most one value, how often the query runs, as a duration in whole seconds such as `5m`. It can't be shorter than the minimum for the query, which is 1m, or 10m for Log Explorer datasets. If it's omitted, the API sets it to that minimum.
  /// [groupBies] Usage depends on specific alert type
  /// [healthCheckIds] Used for configuring health*check*status_notification
  /// [incidentImpacts] Used for configuring incident_alert
  /// [inputIds] Used for configuring stream*live*notifications
  /// [insightClasses] Used for configuring security*insights*alert
  /// [limits] Used for configuring billing*usage*alert
  /// [logoTags] Used for configuring logo*match*alert
  /// [megabitsPerSeconds] Used for configuring advanced*ddos*attack*l4*alert
  /// [newHealths] Used for configuring load*balancing*health_alert
  /// [newStatuses] Used for configuring tunnel*health*event
  /// [packetsPerSeconds] Used for configuring advanced*ddos*attack*l4*alert
  /// [poolIds] Usage depends on specific alert type
  /// [popNames] Usage depends on specific alert type
  /// [products] Used for configuring billing*usage*alert
  /// [projectIds] Used for configuring pages*event*alert
  /// [protocols] Used for configuring advanced*ddos*attack*l4*alert
  /// [queryIds] Used for configuring stakeout*saved*query*daily*digest*alert and stakeout*saved*query*immediate_alert, which require it. Takes exactly one value, the saved query ID.
  /// [queryTags] Usage depends on specific alert type
  /// [requestsPerSeconds] Used for configuring advanced*ddos*attack*l7*alert
  /// [selectors] Usage depends on specific alert type
  /// [services] Used for configuring clickhouse*alert*fw*ent*anomaly
  /// [slos] Usage depends on specific alert type
  /// [sources] Used for configuring custom_analytics, which requires it. Takes exactly one value, the dataset the alert queries.
  /// [statuses] Used for configuring health*check*status_notification
  /// [targetHostnames] Used for configuring advanced*ddos*attack*l7*alert
  /// [targetIps] Used for configuring advanced*ddos*attack*l4*alert
  /// [targetZoneNames] Used for configuring advanced*ddos*attack*l7*alert
  /// [tokenIds] Access service token IDs to include for expiring*service*token_alert. Omit this property to include all current and future service tokens.
  /// [totalSpendDollars] Used for configuring billing*budget*alert. Takes exactly one value, the budget threshold in US dollars, as a string greater than zero.
  /// [trafficExclusions] Used for configuring traffic*anomalies*alert
  /// [tunnelIds] Used for configuring tunnel*health*event
  /// [tunnelNames] Usage depends on specific alert type
  /// [types] Usage depends on specific alert type
  /// [wheres] Usage depends on specific alert type
  /// [zones] Usage depends on specific alert type
  const GetNotificationPoliciesResultFilters({
    required this.actions,
    required this.affectedAsns,
    required this.affectedComponents,
    required this.affectedLocations,
    required this.airportCodes,
    required this.alertTriggerPreferences,
    required this.alertTriggerPreferencesLongWindows,
    required this.alertTriggerPreferencesMinimumThresholds,
    required this.alertTriggerPreferencesOperators,
    required this.alertTriggerPreferencesShortWindows,
    required this.alertTriggerPreferencesValues,
    required this.checkIds,
    required this.enableds,
    required this.environments,
    required this.eventSources,
    required this.eventTypes,
    required this.events,
    required this.executionIntervals,
    required this.groupBies,
    required this.healthCheckIds,
    required this.incidentImpacts,
    required this.inputIds,
    required this.insightClasses,
    required this.limits,
    required this.logoTags,
    required this.megabitsPerSeconds,
    required this.newHealths,
    required this.newStatuses,
    required this.packetsPerSeconds,
    required this.poolIds,
    required this.popNames,
    required this.products,
    required this.projectIds,
    required this.protocols,
    required this.queryIds,
    required this.queryTags,
    required this.requestsPerSeconds,
    required this.selectors,
    required this.services,
    required this.slos,
    required this.sources,
    required this.statuses,
    required this.targetHostnames,
    required this.targetIps,
    required this.targetZoneNames,
    required this.tokenIds,
    required this.totalSpendDollars,
    required this.trafficExclusions,
    required this.tunnelIds,
    required this.tunnelNames,
    required this.types,
    required this.wheres,
    required this.zones,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'affectedAsns': affectedAsns,
      'affectedComponents': affectedComponents,
      'affectedLocations': affectedLocations,
      'airportCodes': airportCodes,
      'alertTriggerPreferences': alertTriggerPreferences,
      'alertTriggerPreferencesLongWindows': alertTriggerPreferencesLongWindows,
      'alertTriggerPreferencesMinimumThresholds': alertTriggerPreferencesMinimumThresholds,
      'alertTriggerPreferencesOperators': alertTriggerPreferencesOperators,
      'alertTriggerPreferencesShortWindows': alertTriggerPreferencesShortWindows,
      'alertTriggerPreferencesValues': alertTriggerPreferencesValues,
      'checkIds': checkIds,
      'enableds': enableds,
      'environments': environments,
      'eventSources': eventSources,
      'eventTypes': eventTypes,
      'events': events,
      'executionIntervals': executionIntervals,
      'groupBies': groupBies,
      'healthCheckIds': healthCheckIds,
      'incidentImpacts': incidentImpacts,
      'inputIds': inputIds,
      'insightClasses': insightClasses,
      'limits': limits,
      'logoTags': logoTags,
      'megabitsPerSeconds': megabitsPerSeconds,
      'newHealths': newHealths,
      'newStatuses': newStatuses,
      'packetsPerSeconds': packetsPerSeconds,
      'poolIds': poolIds,
      'popNames': popNames,
      'products': products,
      'projectIds': projectIds,
      'protocols': protocols,
      'queryIds': queryIds,
      'queryTags': queryTags,
      'requestsPerSeconds': requestsPerSeconds,
      'selectors': selectors,
      'services': services,
      'slos': slos,
      'sources': sources,
      'statuses': statuses,
      'targetHostnames': targetHostnames,
      'targetIps': targetIps,
      'targetZoneNames': targetZoneNames,
      'tokenIds': tokenIds,
      'totalSpendDollars': totalSpendDollars,
      'trafficExclusions': trafficExclusions,
      'tunnelIds': tunnelIds,
      'tunnelNames': tunnelNames,
      'types': types,
      'wheres': wheres,
      'zones': zones,
    };
  }

  factory GetNotificationPoliciesResultFilters.fromMap(Map<String, dynamic> map) {
    return GetNotificationPoliciesResultFilters(
      actions: pulumi.Input.fromValue((map['actions'] as List).cast<String>()),
      affectedAsns: pulumi.Input.fromValue((map['affectedAsns'] as List).cast<String>()),
      affectedComponents: pulumi.Input.fromValue((map['affectedComponents'] as List).cast<String>()),
      affectedLocations: pulumi.Input.fromValue((map['affectedLocations'] as List).cast<String>()),
      airportCodes: pulumi.Input.fromValue((map['airportCodes'] as List).cast<String>()),
      alertTriggerPreferences: pulumi.Input.fromValue((map['alertTriggerPreferences'] as List).cast<String>()),
      alertTriggerPreferencesLongWindows: pulumi.Input.fromValue((map['alertTriggerPreferencesLongWindows'] as List).cast<String>()),
      alertTriggerPreferencesMinimumThresholds: pulumi.Input.fromValue((map['alertTriggerPreferencesMinimumThresholds'] as List).cast<String>()),
      alertTriggerPreferencesOperators: pulumi.Input.fromValue((map['alertTriggerPreferencesOperators'] as List).cast<String>()),
      alertTriggerPreferencesShortWindows: pulumi.Input.fromValue((map['alertTriggerPreferencesShortWindows'] as List).cast<String>()),
      alertTriggerPreferencesValues: pulumi.Input.fromValue((map['alertTriggerPreferencesValues'] as List).cast<String>()),
      checkIds: pulumi.Input.fromValue((map['checkIds'] as List).cast<String>()),
      enableds: pulumi.Input.fromValue((map['enableds'] as List).cast<String>()),
      environments: pulumi.Input.fromValue((map['environments'] as List).cast<String>()),
      eventSources: pulumi.Input.fromValue((map['eventSources'] as List).cast<String>()),
      eventTypes: pulumi.Input.fromValue((map['eventTypes'] as List).cast<String>()),
      events: pulumi.Input.fromValue((map['events'] as List).cast<String>()),
      executionIntervals: pulumi.Input.fromValue((map['executionIntervals'] as List).cast<String>()),
      groupBies: pulumi.Input.fromValue((map['groupBies'] as List).cast<String>()),
      healthCheckIds: pulumi.Input.fromValue((map['healthCheckIds'] as List).cast<String>()),
      incidentImpacts: pulumi.Input.fromValue((map['incidentImpacts'] as List).cast<String>()),
      inputIds: pulumi.Input.fromValue((map['inputIds'] as List).cast<String>()),
      insightClasses: pulumi.Input.fromValue((map['insightClasses'] as List).cast<String>()),
      limits: pulumi.Input.fromValue((map['limits'] as List).cast<String>()),
      logoTags: pulumi.Input.fromValue((map['logoTags'] as List).cast<String>()),
      megabitsPerSeconds: pulumi.Input.fromValue((map['megabitsPerSeconds'] as List).cast<String>()),
      newHealths: pulumi.Input.fromValue((map['newHealths'] as List).cast<String>()),
      newStatuses: pulumi.Input.fromValue((map['newStatuses'] as List).cast<String>()),
      packetsPerSeconds: pulumi.Input.fromValue((map['packetsPerSeconds'] as List).cast<String>()),
      poolIds: pulumi.Input.fromValue((map['poolIds'] as List).cast<String>()),
      popNames: pulumi.Input.fromValue((map['popNames'] as List).cast<String>()),
      products: pulumi.Input.fromValue((map['products'] as List).cast<String>()),
      projectIds: pulumi.Input.fromValue((map['projectIds'] as List).cast<String>()),
      protocols: pulumi.Input.fromValue((map['protocols'] as List).cast<String>()),
      queryIds: pulumi.Input.fromValue((map['queryIds'] as List).cast<String>()),
      queryTags: pulumi.Input.fromValue((map['queryTags'] as List).cast<String>()),
      requestsPerSeconds: pulumi.Input.fromValue((map['requestsPerSeconds'] as List).cast<String>()),
      selectors: pulumi.Input.fromValue((map['selectors'] as List).cast<String>()),
      services: pulumi.Input.fromValue((map['services'] as List).cast<String>()),
      slos: pulumi.Input.fromValue((map['slos'] as List).cast<String>()),
      sources: pulumi.Input.fromValue((map['sources'] as List).cast<String>()),
      statuses: pulumi.Input.fromValue((map['statuses'] as List).cast<String>()),
      targetHostnames: pulumi.Input.fromValue((map['targetHostnames'] as List).cast<String>()),
      targetIps: pulumi.Input.fromValue((map['targetIps'] as List).cast<String>()),
      targetZoneNames: pulumi.Input.fromValue((map['targetZoneNames'] as List).cast<String>()),
      tokenIds: pulumi.Input.fromValue((map['tokenIds'] as List).cast<String>()),
      totalSpendDollars: pulumi.Input.fromValue((map['totalSpendDollars'] as List).cast<String>()),
      trafficExclusions: pulumi.Input.fromValue((map['trafficExclusions'] as List).cast<String>()),
      tunnelIds: pulumi.Input.fromValue((map['tunnelIds'] as List).cast<String>()),
      tunnelNames: pulumi.Input.fromValue((map['tunnelNames'] as List).cast<String>()),
      types: pulumi.Input.fromValue((map['types'] as List).cast<String>()),
      wheres: pulumi.Input.fromValue((map['wheres'] as List).cast<String>()),
      zones: pulumi.Input.fromValue((map['zones'] as List).cast<String>()),
    );
  }
}
