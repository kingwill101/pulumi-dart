// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_tool_data_store_tool_boost_spec_spec.dart';

class const AppVersionSnapshotToolDataStoreToolBoostSpec({
  /// (Output)
  /// The Data Store where the boosting configuration is applied. Full resource
  /// name of DataStore, such as
  /// projects/{project}/locations/{location}/collections/{collection}/dataStores/{dataStore}.
  final pulumi.Input<List<String>?>? dataStores,

  /// (Output)
  /// A list of boosting specifications.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotToolDataStoreToolBoostSpecSpec>?>?
  specs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStores': ?dataStores,
      'specs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotToolDataStoreToolBoostSpecSpec>,
            List<Map<String, dynamic>>
          >(
            specs,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotToolDataStoreToolBoostSpecSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStores: pulumi.decodeOptionalInput(
        map['dataStores'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      specs: pulumi.decodeOptionalInput(
        map['specs'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotToolDataStoreToolBoostSpecSpec.fromMap,
        ),
      ),
    );
  }
}
