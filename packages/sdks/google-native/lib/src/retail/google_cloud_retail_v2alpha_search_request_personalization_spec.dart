// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_search_request_personalization_spec_mode.dart';

/// The specification for personalization.
class const GoogleCloudRetailV2alphaSearchRequestPersonalizationSpec({
  /// Defaults to Mode.AUTO.
  final pulumi.Input<
    GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecMode?
  >?
  mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecMode,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        GoogleCloudRetailV2alphaSearchRequestPersonalizationSpecMode.fromValue,
      ),
    );
  }
}
