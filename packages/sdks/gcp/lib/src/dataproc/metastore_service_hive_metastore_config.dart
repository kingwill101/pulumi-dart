// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metastore_service_hive_metastore_config_auxiliary_version.dart';
import 'metastore_service_hive_metastore_config_kerberos_config.dart';

class const MetastoreServiceHiveMetastoreConfig({
  /// A mapping of Hive metastore version to the auxiliary version configuration.
  /// When specified, a secondary Hive metastore service is created along with the primary service.
  /// All auxiliary versions must be less than the service's primary version.
  /// The key is the auxiliary service name and it must match the regular expression a-z?.
  /// This means that the first character must be a lowercase letter, and all the following characters must be hyphens, lowercase letters, or digits, except the last character, which cannot be a hyphen.
  /// Structure is documented below.
  final pulumi.Input<
    List<MetastoreServiceHiveMetastoreConfigAuxiliaryVersion>?
  >?
  auxiliaryVersions,

  /// A mapping of Hive metastore configuration key-value pairs to apply to the Hive metastore (configured in hive-site.xml).
  /// The mappings override system defaults (some keys cannot be overridden)
  final pulumi.Input<Map<String, String>?>? configOverrides,

  /// The protocol to use for the metastore service endpoint. If unspecified, defaults to `THRIFT`.
  /// Default value is `THRIFT`.
  /// Possible values are: `THRIFT`, `GRPC`.
  final pulumi.Input<String?>? endpointProtocol,

  /// Information used to configure the Hive metastore service as a service principal in a Kerberos realm.
  /// Structure is documented below.
  final pulumi.Input<MetastoreServiceHiveMetastoreConfigKerberosConfig?>?
  kerberosConfig,

  /// The Hive metastore schema version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetastoreServiceHiveMetastoreConfigAuxiliaryVersion>,
            List<Map<String, dynamic>>
          >(
            auxiliaryVersions,
            (value) =>
                pulumi.Input.encodeList<
                  MetastoreServiceHiveMetastoreConfigAuxiliaryVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configOverrides': ?configOverrides,
      'endpointProtocol': ?endpointProtocol,
      'kerberosConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MetastoreServiceHiveMetastoreConfigKerberosConfig,
            Map<String, dynamic>
          >(kerberosConfig, (value) => value.toMap()),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryVersions: pulumi.decodeOptionalInput(
        map['auxiliaryVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          MetastoreServiceHiveMetastoreConfigAuxiliaryVersion.fromMap,
        ),
      ),
      configOverrides: pulumi.decodeOptionalInput(
        map['configOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpointProtocol: pulumi.decodeOptionalInput(
        map['endpointProtocol'],
        pulumi.decodeString,
      ),
      kerberosConfig: pulumi.decodeOptionalObjectInput(
        map['kerberosConfig'],
        MetastoreServiceHiveMetastoreConfigKerberosConfig.fromMap,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
