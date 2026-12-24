// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_big_query_discovery_target.dart';

/// Target used to match against for Discovery.
class const GooglePrivacyDlpV2DiscoveryTarget({
  /// BigQuery target for Discovery. The first target to match a table will be the one applied.
  final pulumi.Input<GooglePrivacyDlpV2BigQueryDiscoveryTarget?>?
  bigQueryTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigQueryTarget':
          ?pulumi.Input.mapOptionalInputValue<
            GooglePrivacyDlpV2BigQueryDiscoveryTarget,
            Map<String, dynamic>
          >(bigQueryTarget, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigQueryTarget: pulumi.decodeOptionalObjectInput(
        map['bigQueryTarget'],
        GooglePrivacyDlpV2BigQueryDiscoveryTarget.fromMap,
      ),
    );
  }
}
