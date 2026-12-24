// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_map_rule.dart';

/// Input properties used for looking up and filtering RouteMap resources.
class const RouteMapState({
  /// The name which should be used for this Route Map. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `rule` block as defined below.
  final pulumi.Input<List<RouteMapRule>?>? rules,

  /// The resource ID of the Virtual Hub. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? virtualHubId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteMapRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<RouteMapRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'virtualHubId': ?virtualHubId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RouteMapRule.fromMap),
      ),
      virtualHubId: pulumi.decodeOptionalInput(
        map['virtualHubId'],
        pulumi.decodeString,
      ),
    );
  }
}
