// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'record_alias.dart';
import 'record_cidr_routing_policy.dart';
import 'record_failover_routing_policy.dart';
import 'record_geolocation_routing_policy.dart';
import 'record_geoproximity_routing_policy.dart';
import 'record_latency_routing_policy.dart';
import 'record_weighted_routing_policy.dart';

/// Input properties used for looking up and filtering Record resources.
class const RecordState({
  /// An alias block. Conflicts with `ttl` & `records`.
  /// Documented below.
  final pulumi.Input<List<RecordAlias>?>? aliases,

  /// Allow creation of this record to overwrite an existing record, if any. This does not affect the ability to update the record using this provider and does not prevent other resources within this provider or manual Route 53 changes outside this provider from overwriting this record. `false` by default. This configuration is not recommended for most environments.
  ///
  /// Exactly one of `records` or `alias` must be specified: this determines whether it's an alias record.
  final pulumi.Input<bool?>? allowOverwrite,

  /// A block indicating a routing policy based on the IP network ranges of requestors. Conflicts with any other routing policy. Documented below.
  final pulumi.Input<RecordCidrRoutingPolicy?>? cidrRoutingPolicy,

  /// A block indicating the routing behavior when associated health check fails. Conflicts with any other routing policy. Documented below.
  final pulumi.Input<List<RecordFailoverRoutingPolicy>?>?
  failoverRoutingPolicies,

  /// [FQDN](https://en.wikipedia.org/wiki/Fully_qualified_domain_name) built using the zone domain and `name`. Does not include trailing `.`.
  final pulumi.Input<String?>? fqdn,

  /// A block indicating a routing policy based on the geolocation of the requestor. Conflicts with any other routing policy. Documented below.
  final pulumi.Input<List<RecordGeolocationRoutingPolicy>?>?
  geolocationRoutingPolicies,

  /// A block indicating a routing policy based on the geoproximity of the requestor. Conflicts with any other routing policy. Documented below.
  final pulumi.Input<RecordGeoproximityRoutingPolicy?>?
  geoproximityRoutingPolicy,

  /// The health check the record should be associated with.
  final pulumi.Input<String?>? healthCheckId,

  /// A block indicating a routing policy based on the latency between the requestor and an AWS region. Conflicts with any other routing policy. Documented below.
  final pulumi.Input<List<RecordLatencyRoutingPolicy>?>? latencyRoutingPolicies,

  /// Set to `true` to indicate a multivalue answer routing policy. Conflicts with any other routing policy.
  final pulumi.Input<bool?>? multivalueAnswerRoutingPolicy,

  /// The name of the record.
  final pulumi.Input<String?>? name,

  /// A string list of records. To specify a single record value longer than 255 characters such as a TXT record for DKIM, add `\"\"` inside the provider configuration string (e.g., `"first255characters\"\"morecharacters"`).
  final pulumi.Input<List<String>?>? records,

  /// Unique identifier to differentiate records with routing policies from one another. Required if using `cidrRoutingPolicy`, `failoverRoutingPolicy`, `geolocationRoutingPolicy`,`geoproximityRoutingPolicy`, `latencyRoutingPolicy`, `multivalueAnswerRoutingPolicy`, or `weightedRoutingPolicy`.
  final pulumi.Input<String?>? setIdentifier,

  /// The TTL of the record.
  final pulumi.Input<int?>? ttl,

  /// The record type. Valid values are `A`, `AAAA`, `CAA`, `CNAME`, `DS`, `HTTPS`, `MX`, `NAPTR`, `NS`, `PTR`, `SOA`, `SPF`, `SRV`, `SSHFP`, `SVCB`, `TLSA`, and `TXT`.
  final pulumi.Input<dynamic>? type,

  /// A block indicating a weighted routing policy. Conflicts with any other routing policy. Documented below.
  final pulumi.Input<List<RecordWeightedRoutingPolicy>?>?
  weightedRoutingPolicies,

  /// The ID of the hosted zone to contain this record.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordAlias>,
            List<Map<String, dynamic>>
          >(
            aliases,
            (value) =>
                pulumi.Input.encodeList<RecordAlias, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'allowOverwrite': ?allowOverwrite,
      'cidrRoutingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RecordCidrRoutingPolicy,
            Map<String, dynamic>
          >(cidrRoutingPolicy, (value) => value.toMap()),
      'failoverRoutingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordFailoverRoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            failoverRoutingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RecordFailoverRoutingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fqdn': ?fqdn,
      'geolocationRoutingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordGeolocationRoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            geolocationRoutingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RecordGeolocationRoutingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'geoproximityRoutingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RecordGeoproximityRoutingPolicy,
            Map<String, dynamic>
          >(geoproximityRoutingPolicy, (value) => value.toMap()),
      'healthCheckId': ?healthCheckId,
      'latencyRoutingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordLatencyRoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            latencyRoutingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RecordLatencyRoutingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multivalueAnswerRoutingPolicy': ?multivalueAnswerRoutingPolicy,
      'name': ?name,
      'records': ?records,
      'setIdentifier': ?setIdentifier,
      'ttl': ?ttl,
      'type': ?type,
      'weightedRoutingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RecordWeightedRoutingPolicy>,
            List<Map<String, dynamic>>
          >(
            weightedRoutingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RecordWeightedRoutingPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeOptionalInput(
        map['aliases'],
        (value) => pulumi.decodeObjectList(value, RecordAlias.fromMap),
      ),
      allowOverwrite: pulumi.decodeOptionalInput(
        map['allowOverwrite'],
        pulumi.decodeBool,
      ),
      cidrRoutingPolicy: pulumi.decodeOptionalObjectInput(
        map['cidrRoutingPolicy'],
        RecordCidrRoutingPolicy.fromMap,
      ),
      failoverRoutingPolicies: pulumi.decodeOptionalInput(
        map['failoverRoutingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RecordFailoverRoutingPolicy.fromMap),
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      geolocationRoutingPolicies: pulumi.decodeOptionalInput(
        map['geolocationRoutingPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          RecordGeolocationRoutingPolicy.fromMap,
        ),
      ),
      geoproximityRoutingPolicy: pulumi.decodeOptionalObjectInput(
        map['geoproximityRoutingPolicy'],
        RecordGeoproximityRoutingPolicy.fromMap,
      ),
      healthCheckId: pulumi.decodeOptionalInput(
        map['healthCheckId'],
        pulumi.decodeString,
      ),
      latencyRoutingPolicies: pulumi.decodeOptionalInput(
        map['latencyRoutingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RecordLatencyRoutingPolicy.fromMap),
      ),
      multivalueAnswerRoutingPolicy: pulumi.decodeOptionalInput(
        map['multivalueAnswerRoutingPolicy'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      records: pulumi.decodeOptionalInput(
        map['records'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      setIdentifier: pulumi.decodeOptionalInput(
        map['setIdentifier'],
        pulumi.decodeString,
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      weightedRoutingPolicies: pulumi.decodeOptionalInput(
        map['weightedRoutingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RecordWeightedRoutingPolicy.fromMap),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
