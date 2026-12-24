// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_tool_version_tool_data_store_spec_data_store_connection.dart';

class const CxToolVersionToolDataStoreSpec({
  /// List of data stores to search.
  /// Structure is documented below.
  required final pulumi.Input<
    List<CxToolVersionToolDataStoreSpecDataStoreConnection>
  >
  dataStoreConnections,

  /// Fallback prompt configurations to use.
  required final pulumi.Input<Map<String, dynamic>> fallbackPrompt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStoreConnections':
          pulumi.Input.mapInputValue<
            List<CxToolVersionToolDataStoreSpecDataStoreConnection>,
            List<Map<String, dynamic>>
          >(
            dataStoreConnections,
            (value) =>
                pulumi.Input.encodeList<
                  CxToolVersionToolDataStoreSpecDataStoreConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fallbackPrompt': fallbackPrompt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStoreConnections: pulumi.decodeInput(
        map['dataStoreConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          CxToolVersionToolDataStoreSpecDataStoreConnection.fromMap,
        ),
      ),
      fallbackPrompt: pulumi.decodeInput(
        map['fallbackPrompt'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
