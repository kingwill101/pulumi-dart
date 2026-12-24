// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipset.dart';
import 'port_set.dart';

/// Definition of RuleVariables
class const RuleVariables({
  /// Property ipSets
  final pulumi.Input<Map<String, IPSet>?>? ipSets,

  /// Property portSets
  final pulumi.Input<Map<String, PortSet>?>? portSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IPSet>,
            Map<String, Map<String, dynamic>>
          >(
            ipSets,
            (value) =>
                pulumi.Input.encodeMapValues<IPSet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'portSets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PortSet>,
            Map<String, Map<String, dynamic>>
          >(
            portSets,
            (value) =>
                pulumi.Input.encodeMapValues<PortSet, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSets: pulumi.decodeOptionalInput(
        map['ipSets'],
        (value) => pulumi.decodeObjectMap(value, IPSet.fromMap),
      ),
      portSets: pulumi.decodeOptionalInput(
        map['portSets'],
        (value) => pulumi.decodeObjectMap(value, PortSet.fromMap),
      ),
    );
  }
}
