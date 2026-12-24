// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_app_data_store_setting_engine.dart';

class const AppVersionSnapshotAppDataStoreSetting({
  /// (Output)
  /// The engines for the app.
  /// Structure is documented below.
  final pulumi.Input<List<AppVersionSnapshotAppDataStoreSettingEngine>?>?
  engines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engines':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppVersionSnapshotAppDataStoreSettingEngine>,
            List<Map<String, dynamic>>
          >(
            engines,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAppDataStoreSettingEngine,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engines: pulumi.decodeOptionalInput(
        map['engines'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAppDataStoreSettingEngine.fromMap,
        ),
      ),
    );
  }
}
