// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_cx_v3beta1_version_variants.dart';

/// The history of variants update.
class const GoogleCloudDialogflowCxV3beta1VariantsHistory({
  /// Update time of the variants.
  final pulumi.Input<String?>? updateTime,

  /// The flow versions as the variants.
  final pulumi.Input<GoogleCloudDialogflowCxV3beta1VersionVariants?>?
  versionVariants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'updateTime': ?updateTime,
      'versionVariants':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowCxV3beta1VersionVariants,
            Map<String, dynamic>
          >(versionVariants, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      versionVariants: pulumi.decodeOptionalObjectInput(
        map['versionVariants'],
        GoogleCloudDialogflowCxV3beta1VersionVariants.fromMap,
      ),
    );
  }
}
