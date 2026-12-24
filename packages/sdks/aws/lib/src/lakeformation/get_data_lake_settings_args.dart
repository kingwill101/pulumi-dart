// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lakeformation_get_data_lake_settings_get_data_lake_settings_args_doc}
/// Arguments for getDataLakeSettings.
/// {@endtemplate}
/// {@macro pulumi_lakeformation_get_data_lake_settings_get_data_lake_settings_args_doc}
class const GetDataLakeSettingsArgs({
  /// Identifier for the Data Catalog. By default, the account ID.
  final pulumi.Input<String?>? catalogId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'catalogId': ?catalogId, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
