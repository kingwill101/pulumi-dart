// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class IpAccessSettingsIpRule {
  /// Description of the IP rule.
  final pulumi.Input<String?>? description;
  /// IP range of the IP rule.
  final pulumi.Input<String> ipRange;

  /// Creates a new [IpAccessSettingsIpRule].
  /// [description] Description of the IP rule.
  /// [ipRange] IP range of the IP rule.
  const IpAccessSettingsIpRule({
    this.description,
    required this.ipRange,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'ipRange': ipRange,
    };
  }

  factory IpAccessSettingsIpRule.fromMap(Map<String, dynamic> map) {
    return IpAccessSettingsIpRule(
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ipRange: pulumi.Input.fromValue(map['ipRange'] as String),
    );
  }
}
