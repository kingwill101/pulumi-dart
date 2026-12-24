// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataCollectionRuleDataSourceIisLog({
  /// Specifies a list of absolute paths where the log files are located.
  required final pulumi.Input<List<String>> logDirectories,

  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDirectories': logDirectories,
      'name': name,
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDirectories: pulumi.decodeInput(
        map['logDirectories'],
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
