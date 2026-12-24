// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotificationPolicyFilters({
  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? actions,

  /// Used for configuring radar_notification
  final pulumi.Input<List<String>?>? affectedAsns,

  /// Used for configuring incident_alert
  final pulumi.Input<List<String>?>? affectedComponents,

  /// Used for configuring radar_notification
  final pulumi.Input<List<String>?>? affectedLocations,

  /// Used for configuring maintenance*event*notification
  final pulumi.Input<List<String>?>? airportCodes,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? alertTriggerPreferences,

  /// Usage depends on specific alert type. Takes at most one value, a duration such as `4h`. custom*analytics requires it when alert*trigger*preferences is slo, zscore*spike, zscore*drop or zscore*spike*and*drop. There it must be at most 24h, and for the z-score types at least six times alert*trigger*preferences*short*window.
  final pulumi.Input<List<String>?>? alertTriggerPreferencesLongWindows,

  /// Usage depends on specific alert type. Takes at most one value, a number as a string.
  final pulumi.Input<List<String>?>? alertTriggerPreferencesMinimumThresholds,

  /// Used for configuring custom*analytics, which requires it. Takes exactly one value, the operator that compares the result with alert*trigger*preferences*value. It must be `&lt;` unless alert*trigger*preferences is threshold.
  final pulumi.Input<List<String>?>? alertTriggerPreferencesOperators,

  /// Usage depends on specific alert type. Takes at most one value, a duration such as `5m`. custom*analytics requires it, and it must be at least 1m there. queues*lag_alert requires it, at least 5m.
  final pulumi.Input<List<String>?>? alertTriggerPreferencesShortWindows,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? alertTriggerPreferencesValues,

  /// Used for configuring magic*endpoint*healthcheck*alert. Takes one or more health check IDs, each a UUID. That alert type requires check*id together with alert*trigger*preferences set to slo, a numeric alert*trigger*preferences_value, and selectors set to failures.
  final pulumi.Input<List<String>?>? checkIds,

  /// Used for configuring load*balancing*pool*enablement*alert
  final pulumi.Input<List<String>?>? enableds,

  /// Used for configuring pages*event*alert
  final pulumi.Input<List<String>?>? environments,

  /// Used for configuring load*balancing*health_alert
  final pulumi.Input<List<String>?>? eventSources,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? eventTypes,

  /// Used for configuring pages*event*alert
  final pulumi.Input<List<String>?>? events,

  /// Used for configuring custom*analytics when source is sql*api. Other sources reject it. Takes at most one value, how often the query runs, as a duration in whole seconds such as `5m`. It can't be shorter than the minimum for the query, which is 1m, or 10m for Log Explorer datasets. If it's omitted, the API sets it to that minimum. Removing it from the configuration while nothing else changes keeps the stored value.
  final pulumi.Input<List<String>?>? executionIntervals,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? groupBies,

  /// Used for configuring health*check*status_notification
  final pulumi.Input<List<String>?>? healthCheckIds,

  /// Used for configuring incident_alert
  final pulumi.Input<List<String>?>? incidentImpacts,

  /// Used for configuring stream*live*notifications
  final pulumi.Input<List<String>?>? inputIds,

  /// Used for configuring security*insights*alert
  final pulumi.Input<List<String>?>? insightClasses,

  /// Used for configuring billing*usage*alert
  final pulumi.Input<List<String>?>? limits,

  /// Used for configuring logo*match*alert
  final pulumi.Input<List<String>?>? logoTags,

  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>?>? megabitsPerSeconds,

  /// Used for configuring load*balancing*health_alert
  final pulumi.Input<List<String>?>? newHealths,

  /// Used for configuring tunnel*health*event
  final pulumi.Input<List<String>?>? newStatuses,

  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>?>? packetsPerSeconds,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? poolIds,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? popNames,

  /// Used for configuring billing*usage*alert
  final pulumi.Input<List<String>?>? products,

  /// Used for configuring pages*event*alert
  final pulumi.Input<List<String>?>? projectIds,

  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>?>? protocols,

  /// Used for configuring stakeout*saved*query*daily*digest*alert and stakeout*saved*query*immediate_alert, which require it. Takes exactly one value, the saved query ID.
  final pulumi.Input<List<String>?>? queryIds,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? queryTags,

  /// Used for configuring advanced*ddos*attack*l7*alert
  final pulumi.Input<List<String>?>? requestsPerSeconds,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? selectors,

  /// Used for configuring clickhouse*alert*fw*ent*anomaly
  final pulumi.Input<List<String>?>? services,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? slos,

  /// Used for configuring custom_analytics, which requires it. Takes exactly one value, the dataset the alert queries.
  final pulumi.Input<List<String>?>? sources,

  /// Used for configuring health*check*status_notification
  final pulumi.Input<List<String>?>? statuses,

  /// Used for configuring advanced*ddos*attack*l7*alert
  final pulumi.Input<List<String>?>? targetHostnames,

  /// Used for configuring advanced*ddos*attack*l4*alert
  final pulumi.Input<List<String>?>? targetIps,

  /// Used for configuring advanced*ddos*attack*l7*alert
  final pulumi.Input<List<String>?>? targetZoneNames,

  /// Access service token IDs to include for expiring*service*token_alert. Omit this property to include all current and future service tokens.
  final pulumi.Input<List<String>?>? tokenIds,

  /// Used for configuring billing*budget*alert. Takes exactly one value, the budget threshold in US dollars, as a string greater than zero.
  final pulumi.Input<List<String>?>? totalSpendDollars,

  /// Used for configuring traffic*anomalies*alert
  final pulumi.Input<List<String>?>? trafficExclusions,

  /// Used for configuring tunnel*health*event
  final pulumi.Input<List<String>?>? tunnelIds,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? tunnelNames,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? types,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? wheres,

  /// Usage depends on specific alert type
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'affectedAsns': ?affectedAsns,
      'affectedComponents': ?affectedComponents,
      'affectedLocations': ?affectedLocations,
      'airportCodes': ?airportCodes,
      'alertTriggerPreferences': ?alertTriggerPreferences,
      'alertTriggerPreferencesLongWindows': ?alertTriggerPreferencesLongWindows,
      'alertTriggerPreferencesMinimumThresholds':
          ?alertTriggerPreferencesMinimumThresholds,
      'alertTriggerPreferencesOperators': ?alertTriggerPreferencesOperators,
      'alertTriggerPreferencesShortWindows':
          ?alertTriggerPreferencesShortWindows,
      'alertTriggerPreferencesValues': ?alertTriggerPreferencesValues,
      'checkIds': ?checkIds,
      'enableds': ?enableds,
      'environments': ?environments,
      'eventSources': ?eventSources,
      'eventTypes': ?eventTypes,
      'events': ?events,
      'executionIntervals': ?executionIntervals,
      'groupBies': ?groupBies,
      'healthCheckIds': ?healthCheckIds,
      'incidentImpacts': ?incidentImpacts,
      'inputIds': ?inputIds,
      'insightClasses': ?insightClasses,
      'limits': ?limits,
      'logoTags': ?logoTags,
      'megabitsPerSeconds': ?megabitsPerSeconds,
      'newHealths': ?newHealths,
      'newStatuses': ?newStatuses,
      'packetsPerSeconds': ?packetsPerSeconds,
      'poolIds': ?poolIds,
      'popNames': ?popNames,
      'products': ?products,
      'projectIds': ?projectIds,
      'protocols': ?protocols,
      'queryIds': ?queryIds,
      'queryTags': ?queryTags,
      'requestsPerSeconds': ?requestsPerSeconds,
      'selectors': ?selectors,
      'services': ?services,
      'slos': ?slos,
      'sources': ?sources,
      'statuses': ?statuses,
      'targetHostnames': ?targetHostnames,
      'targetIps': ?targetIps,
      'targetZoneNames': ?targetZoneNames,
      'tokenIds': ?tokenIds,
      'totalSpendDollars': ?totalSpendDollars,
      'trafficExclusions': ?trafficExclusions,
      'tunnelIds': ?tunnelIds,
      'tunnelNames': ?tunnelNames,
      'types': ?types,
      'wheres': ?wheres,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      affectedAsns: pulumi.decodeOptionalInput(
        map['affectedAsns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      affectedComponents: pulumi.decodeOptionalInput(
        map['affectedComponents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      affectedLocations: pulumi.decodeOptionalInput(
        map['affectedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      airportCodes: pulumi.decodeOptionalInput(
        map['airportCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertTriggerPreferences: pulumi.decodeOptionalInput(
        map['alertTriggerPreferences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertTriggerPreferencesLongWindows: pulumi.decodeOptionalInput(
        map['alertTriggerPreferencesLongWindows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertTriggerPreferencesMinimumThresholds: pulumi.decodeOptionalInput(
        map['alertTriggerPreferencesMinimumThresholds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertTriggerPreferencesOperators: pulumi.decodeOptionalInput(
        map['alertTriggerPreferencesOperators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertTriggerPreferencesShortWindows: pulumi.decodeOptionalInput(
        map['alertTriggerPreferencesShortWindows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertTriggerPreferencesValues: pulumi.decodeOptionalInput(
        map['alertTriggerPreferencesValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      checkIds: pulumi.decodeOptionalInput(
        map['checkIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enableds: pulumi.decodeOptionalInput(
        map['enableds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eventSources: pulumi.decodeOptionalInput(
        map['eventSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      eventTypes: pulumi.decodeOptionalInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      executionIntervals: pulumi.decodeOptionalInput(
        map['executionIntervals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupBies: pulumi.decodeOptionalInput(
        map['groupBies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthCheckIds: pulumi.decodeOptionalInput(
        map['healthCheckIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      incidentImpacts: pulumi.decodeOptionalInput(
        map['incidentImpacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      inputIds: pulumi.decodeOptionalInput(
        map['inputIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      insightClasses: pulumi.decodeOptionalInput(
        map['insightClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      limits: pulumi.decodeOptionalInput(
        map['limits'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logoTags: pulumi.decodeOptionalInput(
        map['logoTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      megabitsPerSeconds: pulumi.decodeOptionalInput(
        map['megabitsPerSeconds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newHealths: pulumi.decodeOptionalInput(
        map['newHealths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      newStatuses: pulumi.decodeOptionalInput(
        map['newStatuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      packetsPerSeconds: pulumi.decodeOptionalInput(
        map['packetsPerSeconds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      poolIds: pulumi.decodeOptionalInput(
        map['poolIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      popNames: pulumi.decodeOptionalInput(
        map['popNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      products: pulumi.decodeOptionalInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectIds: pulumi.decodeOptionalInput(
        map['projectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      protocols: pulumi.decodeOptionalInput(
        map['protocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryIds: pulumi.decodeOptionalInput(
        map['queryIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryTags: pulumi.decodeOptionalInput(
        map['queryTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requestsPerSeconds: pulumi.decodeOptionalInput(
        map['requestsPerSeconds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slos: pulumi.decodeOptionalInput(
        map['slos'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetHostnames: pulumi.decodeOptionalInput(
        map['targetHostnames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetIps: pulumi.decodeOptionalInput(
        map['targetIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetZoneNames: pulumi.decodeOptionalInput(
        map['targetZoneNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenIds: pulumi.decodeOptionalInput(
        map['tokenIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      totalSpendDollars: pulumi.decodeOptionalInput(
        map['totalSpendDollars'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trafficExclusions: pulumi.decodeOptionalInput(
        map['trafficExclusions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnelIds: pulumi.decodeOptionalInput(
        map['tunnelIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tunnelNames: pulumi.decodeOptionalInput(
        map['tunnelNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      wheres: pulumi.decodeOptionalInput(
        map['wheres'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
