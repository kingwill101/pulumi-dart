// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2beta_search_request_personalization_spec_mode.dart';

/// The specification for personalization.
class const GoogleCloudRetailV2betaSearchRequestPersonalizationSpec({
  /// Defaults to Mode.AUTO.
  final pulumi.Input<
    GoogleCloudRetailV2betaSearchRequestPersonalizationSpecMode?
  >?
  mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2betaSearchRequestPersonalizationSpecMode,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        GoogleCloudRetailV2betaSearchRequestPersonalizationSpecMode.fromValue,
      ),
    );
  }
}
