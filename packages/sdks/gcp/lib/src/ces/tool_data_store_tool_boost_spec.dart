// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_boost_spec_spec.dart';

class const ToolDataStoreToolBoostSpec({
  /// The Data Store where the boosting configuration is applied. Full resource
  /// name of DataStore, such as
  /// projects/{project}/locations/{location}/collections/{collection}/dataStores/{dataStore}.
  required final pulumi.Input<List<String>> dataStores,

  /// A list of boosting specifications.
  /// Structure is documented below.
  required final pulumi.Input<List<ToolDataStoreToolBoostSpecSpec>> specs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStores': dataStores,
      'specs':
          pulumi.Input.mapInputValue<
            List<ToolDataStoreToolBoostSpecSpec>,
            List<Map<String, dynamic>>
          >(
            specs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolDataStoreToolBoostSpecSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStores: pulumi.decodeInput(
        map['dataStores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      specs: pulumi.decodeInput(
        map['specs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolDataStoreToolBoostSpecSpec.fromMap,
        ),
      ),
    );
  }
}
