// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_routing_enrichment_response.dart';
import 'static_string_routing_enrichment_response.dart';

class const RoutingEnrichmentsResponse({
  final pulumi.Input<List<DynamicRoutingEnrichmentResponse>?>? dynamic_,
  final pulumi.Input<List<StaticStringRoutingEnrichmentResponse>?>? static,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamic':
          ?pulumi.Input.mapOptionalInputValue<
            List<DynamicRoutingEnrichmentResponse>,
            List<Map<String, dynamic>>
          >(
            dynamic_,
            (value) =>
                pulumi.Input.encodeList<
                  DynamicRoutingEnrichmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'static':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticStringRoutingEnrichmentResponse>,
            List<Map<String, dynamic>>
          >(
            static,
            (value) =>
                pulumi.Input.encodeList<
                  StaticStringRoutingEnrichmentResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamic_: pulumi.decodeOptionalInput(
        map['dynamic'],
        (value) => pulumi.decodeObjectList(
          value,
          DynamicRoutingEnrichmentResponse.fromMap,
        ),
      ),
      static: pulumi.decodeOptionalInput(
        map['static'],
        (value) => pulumi.decodeObjectList(
          value,
          StaticStringRoutingEnrichmentResponse.fromMap,
        ),
      ),
    );
  }
}
