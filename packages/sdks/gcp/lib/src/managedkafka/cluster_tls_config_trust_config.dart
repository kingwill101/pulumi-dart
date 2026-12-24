// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_tls_config_trust_config_cas_config.dart';

class const ClusterTlsConfigTrustConfig({
  /// Configuration for the Google Certificate Authority Service. To support mTLS, you must specify at least one `casConfigs` block. A maximum of 10 CA pools can be specified. Additional CA pools may be specified with additional `casConfigs` blocks.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterTlsConfigTrustConfigCasConfig>?>? casConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'casConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterTlsConfigTrustConfigCasConfig>,
            List<Map<String, dynamic>>
          >(
            casConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterTlsConfigTrustConfigCasConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      casConfigs: pulumi.decodeOptionalInput(
        map['casConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterTlsConfigTrustConfigCasConfig.fromMap,
        ),
      ),
    );
  }
}
