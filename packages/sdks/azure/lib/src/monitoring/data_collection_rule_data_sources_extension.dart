// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDataSourcesExtension({
  /// A JSON String which specifies the extension setting.
  final pulumi.Input<String?>? extensionJson,

  /// The name of the VM extension.
  required final pulumi.Input<String> extensionName,

  /// Specifies a list of data sources this extension needs data from. An item should be a name of a supported data source which produces only one stream. Supported data sources type: `performanceCounter`, `windowsEventLog`,and `syslog`.
  final pulumi.Input<List<String>?>? inputDataSources,

  /// The name which should be used for this data source. This name should be unique across all data sources regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// Specifies a list of streams that this data source will be sent to. A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to. Possible values include but not limited to `Microsoft-Event`, `Microsoft-InsightsMetrics`, `Microsoft-Perf`, `Microsoft-Syslog`, `Microsoft-WindowsEvent`.
  required final pulumi.Input<List<String>> streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionJson': ?extensionJson,
      'extensionName': extensionName,
      'inputDataSources': ?inputDataSources,
      'name': name,
      'streams': streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionJson: pulumi.decodeOptionalInput(
        map['extensionJson'],
        pulumi.decodeString,
      ),
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      inputDataSources: pulumi.decodeOptionalInput(
        map['inputDataSources'],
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
