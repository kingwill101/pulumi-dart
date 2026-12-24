// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_flow_folder_response.dart';
import 'power_query_source_response.dart';

/// Power Query data flow.
class const WranglingDataFlowResponse({
  /// List of tags that can be used for describing the data flow.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The description of the data flow.
  final pulumi.Input<String?>? description,

  /// Locale of the Power query mashup document.
  final pulumi.Input<String?>? documentLocale,

  /// The folder that this data flow is in. If not specified, Data flow will appear at the root level.
  final pulumi.Input<DataFlowFolderResponse?>? folder,

  /// Power query mashup script.
  final pulumi.Input<String?>? script,

  /// List of sources in Power Query.
  final pulumi.Input<List<PowerQuerySourceResponse>?>? sources,

  /// Type of data flow.
  /// Expected value is 'WranglingDataFlow'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'documentLocale': ?documentLocale,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowFolderResponse,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'script': ?script,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<PowerQuerySourceResponse>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<
                  PowerQuerySourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      documentLocale: pulumi.decodeOptionalInput(
        map['documentLocale'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DataFlowFolderResponse.fromMap,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) =>
            pulumi.decodeObjectList(value, PowerQuerySourceResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
