// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of which data will be collected from a separate VM extension that integrates with the Azure Monitor Agent.
/// Collected from either Windows and Linux machines, depending on which extension is defined.
class const ExtensionDataSourceResponse({
  /// The name of the VM extension.
  required final pulumi.Input<String> extensionName,

  /// The extension settings. The format is specific for particular extension.
  final pulumi.Input<dynamic>? extensionSettings,

  /// The list of data sources this extension needs data from.
  final pulumi.Input<List<String>?>? inputDataSources,

  /// A friendly name for the data source.
  /// This name should be unique across all data sources (regardless of type) within the data collection rule.
  final pulumi.Input<String?>? name,

  /// List of streams that this data source will be sent to.
  /// A stream indicates what schema will be used for this data and usually what table in Log Analytics the data will be sent to.
  final pulumi.Input<List<String>?>? streams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extensionName': extensionName,
      'extensionSettings': ?extensionSettings,
      'inputDataSources': ?inputDataSources,
      'name': ?name,
      'streams': ?streams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extensionName: pulumi.decodeInput(
        map['extensionName'],
        pulumi.decodeString,
      ),
      extensionSettings: pulumi.decodeOptionalInput(
        map['extensionSettings'],
        (value) => value,
      ),
      inputDataSources: pulumi.decodeOptionalInput(
        map['inputDataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      streams: pulumi.decodeOptionalInput(
        map['streams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
