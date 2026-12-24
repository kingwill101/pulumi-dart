// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_fusion_source_sub_type.dart';

class const AlertRuleFusionSource({
  /// Whether this source signal is enabled or disabled in Fusion detection? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name of the Fusion source signal. Refer to Fusion alert rule template for supported values.
  required final pulumi.Input<String> name,

  /// One or more `subType` blocks as defined below.
  final pulumi.Input<List<AlertRuleFusionSourceSubType>?>? subTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'subTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleFusionSourceSubType>,
            List<Map<String, dynamic>>
          >(
            subTypes,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleFusionSourceSubType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subTypes: pulumi.decodeOptionalInput(
        map['subTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleFusionSourceSubType.fromMap,
        ),
      ),
    );
  }
}
