// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_viewer_mtls_config_trust_store_config.dart';

class const DistributionViewerMtlsConfig({
  /// The mode for viewer mTLS. Valid values: `required`, `optional`.
  final pulumi.Input<String?>? mode,

  /// The trust store configuration for viewer mTLS (maximum one).
  final pulumi.Input<DistributionViewerMtlsConfigTrustStoreConfig?>?
  trustStoreConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'trustStoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionViewerMtlsConfigTrustStoreConfig,
            Map<String, dynamic>
          >(trustStoreConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      trustStoreConfig: pulumi.decodeOptionalObjectInput(
        map['trustStoreConfig'],
        DistributionViewerMtlsConfigTrustStoreConfig.fromMap,
      ),
    );
  }
}
