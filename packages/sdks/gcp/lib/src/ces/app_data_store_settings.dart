// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_data_store_settings_engine.dart';

class const AppDataStoreSettings({
  /// (Output)
  /// The engines for the app.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedDataStoreSettingsEngines"&gt;&lt;/a&gt;The `engines` block contains:
  final pulumi.Input<List<AppDataStoreSettingsEngine>?>? engines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engines':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppDataStoreSettingsEngine>,
            List<Map<String, dynamic>>
          >(
            engines,
            (value) =>
                pulumi.Input.encodeList<
                  AppDataStoreSettingsEngine,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engines: pulumi.decodeOptionalInput(
        map['engines'],
        (value) =>
            pulumi.decodeObjectList(value, AppDataStoreSettingsEngine.fromMap),
      ),
    );
  }
}
