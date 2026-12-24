// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_routing_enrichment.dart';
import 'static_string_routing_enrichment.dart';

class const RoutingEnrichments({
  final pulumi.Input<List<DynamicRoutingEnrichment>?>? dynamic_,
  final pulumi.Input<List<StaticStringRoutingEnrichment>?>? static,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamic':
          ?pulumi.Input.mapOptionalInputValue<
            List<DynamicRoutingEnrichment>,
            List<Map<String, dynamic>>
          >(
            dynamic_,
            (value) =>
                pulumi.Input.encodeList<
                  DynamicRoutingEnrichment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'static':
          ?pulumi.Input.mapOptionalInputValue<
            List<StaticStringRoutingEnrichment>,
            List<Map<String, dynamic>>
          >(
            static,
            (value) =>
                pulumi.Input.encodeList<
                  StaticStringRoutingEnrichment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamic_: pulumi.decodeOptionalInput(
        map['dynamic'],
        (value) =>
            pulumi.decodeObjectList(value, DynamicRoutingEnrichment.fromMap),
      ),
      static: pulumi.decodeOptionalInput(
        map['static'],
        (value) => pulumi.decodeObjectList(
          value,
          StaticStringRoutingEnrichment.fromMap,
        ),
      ),
    );
  }
}
