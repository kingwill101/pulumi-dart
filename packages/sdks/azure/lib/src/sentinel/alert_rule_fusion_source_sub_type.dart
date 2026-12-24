// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertRuleFusionSourceSubType({
  /// Whether this source subtype under source signal is enabled or disabled in Fusion detection. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The Name of the source subtype under a given source signal in Fusion detection. Refer to Fusion alert rule template for supported values.
  required final pulumi.Input<String> name,

  /// A list of severities that are enabled for this source subtype consumed in Fusion detection. Possible values for each element are `High`, `Medium`, `Low`, `Informational`.
  required final pulumi.Input<List<String>> severitiesAlloweds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'severitiesAlloweds': severitiesAlloweds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      severitiesAlloweds: pulumi.decodeInput(
        map['severitiesAlloweds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
