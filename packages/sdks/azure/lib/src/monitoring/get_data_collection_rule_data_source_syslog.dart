// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataCollectionRuleDataSourceSyslog({
  /// Specifies a list of facility names. Use a wildcard `*` to collect logs for all facility names. Possible values are `auth`, `authpriv`, `cron`, `daemon`, `kern`, `lpr`, `mail`, `mark`, `news`, `syslog`, `user`, `uucp`, `local0`, `local1`, `local2`, `local3`, `local4`, `local5`, `local6`, `local7`,and `*`.
  required final pulumi.Input<List<String>> facilityNames,

  /// Specifies a list of log levels. Use a wildcard `*` to collect logs for all log levels. Possible values are `Debug`,  `Info`, `Notice`, `Warning`, `Error`, `Critical`, `Alert`, `Emergency`,and `*`.
  required final pulumi.Input<List<String>> logLevels,

  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'facilityNames': facilityNames,
      'logLevels': logLevels,
      'name': name,
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      facilityNames: pulumi.decodeInput(
        map['facilityNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logLevels: pulumi.decodeInput(
        map['logLevels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
