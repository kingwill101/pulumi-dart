// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain.dart';
import 'http_route_rule.dart';

/// Http Route Config properties
class const HttpRouteConfigProperties({
  /// Custom domain bindings for http Routes' hostnames.
  final pulumi.Input<List<CustomDomain>?>? customDomains,

  /// Routing Rules for http route resource.
  final pulumi.Input<List<HttpRouteRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDomains':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomDomain>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<CustomDomain, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<HttpRouteRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<HttpRouteRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(value, CustomDomain.fromMap),
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, HttpRouteRule.fromMap),
      ),
    );
  }
}
