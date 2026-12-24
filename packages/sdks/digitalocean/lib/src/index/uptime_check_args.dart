// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_uptime_check_uptime_check_args_doc}
/// The set of arguments for UptimeCheck.
/// {@endtemplate}
/// {@macro pulumi_index_uptime_check_uptime_check_args_doc}
class const UptimeCheckArgs({
  /// A boolean value indicating whether the check is enabled/disabled.
  final pulumi.Input<bool?>? enabled,

  /// A human-friendly display name for the check.
  final pulumi.Input<String?>? name,

  /// An array containing the selected regions to perform healthchecks from: "usEast", "usWest", "euWest", "seAsia"
  final pulumi.Input<List<String>?>? regions,

  /// The endpoint to perform healthchecks on.
  required final pulumi.Input<String> target,

  /// The type of health check to perform: 'ping' 'http' 'https'.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': ?name,
      'regions': ?regions,
      'target': target,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
