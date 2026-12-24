// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataCollectionRuleDataSourceWindowsEventLog({
  /// Specifies the name of the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  required final pulumi.Input<List<String>> streams,

  /// Specifies a list of Windows Event Log queries in XPath expression.
  required final pulumi.Input<List<String>> xPathQueries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'streams': streams,
      'xPathQueries': xPathQueries,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      streams: pulumi.decodeInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      xPathQueries: pulumi.decodeInput(
        map['xPathQueries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
