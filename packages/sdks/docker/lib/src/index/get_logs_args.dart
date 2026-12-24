// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_logs_get_logs_args_doc}
/// Arguments for getLogs.
/// {@endtemplate}
/// {@macro pulumi_index_get_logs_get_logs_args_doc}
class const GetLogsArgs({
  final pulumi.Input<bool?>? details,

  /// Discard headers that docker appends to each log entry
  final pulumi.Input<bool?>? discardHeaders,
  final pulumi.Input<bool?>? follow,

  /// If true populate computed value `logsListString`
  final pulumi.Input<bool?>? logsListStringEnabled,

  /// The name of the Docker Container
  required final pulumi.Input<String> name,
  final pulumi.Input<bool?>? showStderr,
  final pulumi.Input<bool?>? showStdout,
  final pulumi.Input<String?>? since,
  final pulumi.Input<String?>? tail,
  final pulumi.Input<bool?>? timestamps,
  final pulumi.Input<String?>? until,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'discardHeaders': ?discardHeaders,
      'follow': ?follow,
      'logsListStringEnabled': ?logsListStringEnabled,
      'name': name,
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
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeBool),
      discardHeaders: pulumi.decodeOptionalInput(
        map['discardHeaders'],
        pulumi.decodeBool,
      ),
      follow: pulumi.decodeOptionalInput(map['follow'], pulumi.decodeBool),
      logsListStringEnabled: pulumi.decodeOptionalInput(
        map['logsListStringEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      showStderr: pulumi.decodeOptionalInput(
        map['showStderr'],
        pulumi.decodeBool,
      ),
      showStdout: pulumi.decodeOptionalInput(
        map['showStdout'],
        pulumi.decodeBool,
      ),
      since: pulumi.decodeOptionalInput(map['since'], pulumi.decodeString),
      tail: pulumi.decodeOptionalInput(map['tail'], pulumi.decodeString),
      timestamps: pulumi.decodeOptionalInput(
        map['timestamps'],
        pulumi.decodeBool,
      ),
      until: pulumi.decodeOptionalInput(map['until'], pulumi.decodeString),
    );
  }
}
