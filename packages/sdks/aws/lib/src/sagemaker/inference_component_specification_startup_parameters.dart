// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentSpecificationStartupParameters({
  /// Timeout in seconds for the inference container to pass health check. Valid values: `60`-`3600`.
  final pulumi.Input<int?>? containerStartupHealthCheckTimeoutInSeconds,

  /// Timeout in seconds to download and extract the model. Valid values: `60`-`3600`.
  final pulumi.Input<int?>? modelDataDownloadTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerStartupHealthCheckTimeoutInSeconds':
          ?containerStartupHealthCheckTimeoutInSeconds,
      'modelDataDownloadTimeoutInSeconds': ?modelDataDownloadTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerStartupHealthCheckTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['containerStartupHealthCheckTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      modelDataDownloadTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['modelDataDownloadTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
