// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The call rate limit Cognitive Services account.
class const RegionSettingResponse({
  /// Maps the region to the regional custom subdomain.
  final pulumi.Input<String?>? customsubdomain,

  /// Name of the region.
  final pulumi.Input<String?>? name,

  /// A value for priority or weighted routing methods.
  final pulumi.Input<double?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customsubdomain': ?customsubdomain,
      'name': ?name,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customsubdomain: pulumi.decodeOptionalInput(
        map['customsubdomain'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeNumber),
    );
  }
}
