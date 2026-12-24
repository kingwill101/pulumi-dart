// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hive_metastore_config_endpoint_protocol_metastore_v1alpha.dart';
import 'kerberos_config_metastore_v1alpha.dart';

/// Specifies configuration information specific to running Hive metastore software as the metastore service.
class const HiveMetastoreConfigMetastoreV1alpha({
  /// A mapping of Hive metastore version to the auxiliary version configuration. When specified, a secondary Hive metastore service is created along with the primary service. All auxiliary versions must be less than the service's primary version. The key is the auxiliary service name and it must match the regular expression a-z?. This means that the first character must be a lowercase letter, and all the following characters must be hyphens, lowercase letters, or digits, except the last character, which cannot be a hyphen.
  final pulumi.Input<Map<String, String>?>? auxiliaryVersions,

  /// A mapping of Hive metastore configuration key-value pairs to apply to the Hive metastore (configured in hive-site.xml). The mappings override system defaults (some keys cannot be overridden). These overrides are also applied to auxiliary versions and can be further customized in the auxiliary version's AuxiliaryVersionConfig.
  final pulumi.Input<Map<String, String>?>? configOverrides,

  /// The protocol to use for the metastore service endpoint. If unspecified, defaults to THRIFT.
  final pulumi.Input<HiveMetastoreConfigEndpointProtocolMetastoreV1alpha?>?
  endpointProtocol,

  /// Information used to configure the Hive metastore service as a service principal in a Kerberos realm. To disable Kerberos, use the UpdateService method and specify this field's path (hive_metastore_config.kerberos_config) in the request's update_mask while omitting this field from the request's service.
  final pulumi.Input<KerberosConfigMetastoreV1alpha?>? kerberosConfig,

  /// Immutable. The Hive metastore schema version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryVersions': ?auxiliaryVersions,
      'configOverrides': ?configOverrides,
      'endpointProtocol':
          ?pulumi.Input.mapOptionalInputValue<
            HiveMetastoreConfigEndpointProtocolMetastoreV1alpha,
            String
          >(endpointProtocol, (value) => value.wireValue),
      'kerberosConfig':
          ?pulumi.Input.mapOptionalInputValue<
            KerberosConfigMetastoreV1alpha,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryVersions: pulumi.decodeOptionalInput(
        map['auxiliaryVersions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      configOverrides: pulumi.decodeOptionalInput(
        map['configOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpointProtocol: pulumi.decodeEnumOptionalInput(
        map['endpointProtocol'],
        HiveMetastoreConfigEndpointProtocolMetastoreV1alpha.fromValue,
      ),
      kerberosConfig: pulumi.decodeOptionalObjectInput(
        map['kerberosConfig'],
        KerberosConfigMetastoreV1alpha.fromMap,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
