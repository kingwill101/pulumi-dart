// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'otel_enrichment_exclude_filter.dart';
import 'otel_enrichment_include_filter.dart';
import 'otel_enrichment_timeouts.dart';

/// {@template pulumi_cloudwatch_otel_enrichment_otel_enrichment_args_doc}
/// The set of arguments for OtelEnrichment.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_otel_enrichment_otel_enrichment_args_doc}
class const OtelEnrichmentArgs({
  /// Namespaces and metric names to leave unenriched. See below.
  final pulumi.Input<List<OtelEnrichmentExcludeFilter>?>? excludeFilters,

  /// Namespaces and metric names to enrich. See below.
  final pulumi.Input<List<OtelEnrichmentIncludeFilter>?>? includeFilters,

  /// AWS region where this resource is managed.
  final pulumi.Input<String?>? region,
  final pulumi.Input<OtelEnrichmentTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<OtelEnrichmentExcludeFilter>,
            List<Map<String, dynamic>>
          >(
            excludeFilters,
            (value) =>
                pulumi.Input.encodeList<
                  OtelEnrichmentExcludeFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includeFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<OtelEnrichmentIncludeFilter>,
            List<Map<String, dynamic>>
          >(
            includeFilters,
            (value) =>
                pulumi.Input.encodeList<
                  OtelEnrichmentIncludeFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            OtelEnrichmentTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeFilters: pulumi.decodeOptionalInput(
        map['excludeFilters'],
        (value) =>
            pulumi.decodeObjectList(value, OtelEnrichmentExcludeFilter.fromMap),
      ),
      includeFilters: pulumi.decodeOptionalInput(
        map['includeFilters'],
        (value) =>
            pulumi.decodeObjectList(value, OtelEnrichmentIncludeFilter.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        OtelEnrichmentTimeouts.fromMap,
      ),
    );
  }
}
