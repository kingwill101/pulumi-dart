// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipset_response.dart';
import 'port_set_response.dart';

/// Definition of RuleVariables
class const RuleVariablesResponse({
  /// Property ipSets
  final pulumi.Input<Map<String, IPSetResponse>?>? ipSets,

  /// Property portSets
  final pulumi.Input<Map<String, PortSetResponse>?>? portSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipSets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, IPSetResponse>,
            Map<String, Map<String, dynamic>>
          >(
            ipSets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  IPSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portSets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PortSetResponse>,
            Map<String, Map<String, dynamic>>
          >(
            portSets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PortSetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipSets: pulumi.decodeOptionalInput(
        map['ipSets'],
        (value) => pulumi.decodeObjectMap(value, IPSetResponse.fromMap),
      ),
      portSets: pulumi.decodeOptionalInput(
        map['portSets'],
        (value) => pulumi.decodeObjectMap(value, PortSetResponse.fromMap),
      ),
    );
  }
}
