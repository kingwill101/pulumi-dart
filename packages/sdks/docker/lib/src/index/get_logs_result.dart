// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLogs.
class const GetLogsResult({
  final bool? details,

  /// Discard headers that docker appends to each log entry
  final bool? discardHeaders,
  final bool? follow,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// If true populate computed value `logsListString`
  final bool? logsListStringEnabled,

  /// List of container logs, each element is a line.
  final List<String>? logsListStrings,

  /// The name of the Docker Container
  final String? name,
  final bool? showStderr,
  final bool? showStdout,
  final String? since,
  final String? tail,
  final bool? timestamps,
  final String? until,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'discardHeaders': ?discardHeaders,
      'follow': ?follow,
      'id': ?id,
      'logsListStringEnabled': ?logsListStringEnabled,
      'logsListStrings': ?logsListStrings,
      'name': ?name,
      'showStderr': ?showStderr,
      'showStdout': ?showStdout,
      'since': ?since,
      'tail': ?tail,
      'timestamps': ?timestamps,
      'until': ?until,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptional(map['details'], pulumi.decodeBool),
      discardHeaders: pulumi.decodeOptional(
        map['discardHeaders'],
        pulumi.decodeBool,
      ),
      follow: pulumi.decodeOptional(map['follow'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logsListStringEnabled: pulumi.decodeOptional(
        map['logsListStringEnabled'],
        pulumi.decodeBool,
      ),
      logsListStrings: pulumi.decodeOptional(
        map['logsListStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      showStderr: pulumi.decodeOptional(map['showStderr'], pulumi.decodeBool),
      showStdout: pulumi.decodeOptional(map['showStdout'], pulumi.decodeBool),
      since: pulumi.decodeOptional(map['since'], pulumi.decodeString),
      tail: pulumi.decodeOptional(map['tail'], pulumi.decodeString),
      timestamps: pulumi.decodeOptional(map['timestamps'], pulumi.decodeBool),
      until: pulumi.decodeOptional(map['until'], pulumi.decodeString),
    );
  }
}
