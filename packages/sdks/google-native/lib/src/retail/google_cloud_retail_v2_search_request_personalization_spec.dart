// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2_search_request_personalization_spec_mode.dart';

/// The specification for personalization.
class const GoogleCloudRetailV2SearchRequestPersonalizationSpec({
  /// Defaults to Mode.AUTO.
  final pulumi.Input<GoogleCloudRetailV2SearchRequestPersonalizationSpecMode?>?
  mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2SearchRequestPersonalizationSpecMode,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        GoogleCloudRetailV2SearchRequestPersonalizationSpecMode.fromValue,
      ),
    );
  }
}
