// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_metastore_service_hive_metastore_config_auxiliary_version.dart';
import 'get_metastore_service_hive_metastore_config_kerberos_config.dart';

class const GetMetastoreServiceHiveMetastoreConfig({
  /// A mapping of Hive metastore version to the auxiliary version configuration.
  /// When specified, a secondary Hive metastore service is created along with the primary service.
  /// All auxiliary versions must be less than the service's primary version.
  /// The key is the auxiliary service name and it must match the regular expression a-z?.
  /// This means that the first character must be a lowercase letter, and all the following characters must be hyphens, lowercase letters, or digits, except the last character, which cannot be a hyphen.
  required final pulumi.Input<
    List<GetMetastoreServiceHiveMetastoreConfigAuxiliaryVersion>
  >
  auxiliaryVersions,

  /// A mapping of Hive metastore configuration key-value pairs to apply to the Hive metastore (configured in hive-site.xml).
  /// The mappings override system defaults (some keys cannot be overridden)
  required final pulumi.Input<Map<String, String>> configOverrides,

  /// The protocol to use for the metastore service endpoint. If unspecified, defaults to 'THRIFT'. Default value: "THRIFT" Possible values: ["THRIFT", "GRPC"]
  required final pulumi.Input<String> endpointProtocol,

  /// Information used to configure the Hive metastore service as a service principal in a Kerberos realm.
  required final pulumi.Input<
    List<GetMetastoreServiceHiveMetastoreConfigKerberosConfig>
  >
  kerberosConfigs,

  /// The Hive metastore schema version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auxiliaryVersions':
          pulumi.Input.mapInputValue<
            List<GetMetastoreServiceHiveMetastoreConfigAuxiliaryVersion>,
            List<Map<String, dynamic>>
          >(
            auxiliaryVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GetMetastoreServiceHiveMetastoreConfigAuxiliaryVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'configOverrides': configOverrides,
      'endpointProtocol': endpointProtocol,
      'kerberosConfigs':
          pulumi.Input.mapInputValue<
            List<GetMetastoreServiceHiveMetastoreConfigKerberosConfig>,
            List<Map<String, dynamic>>
          >(
            kerberosConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetMetastoreServiceHiveMetastoreConfigKerberosConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auxiliaryVersions: pulumi.decodeInput(
        map['auxiliaryVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceHiveMetastoreConfigAuxiliaryVersion.fromMap,
        ),
      ),
      configOverrides: pulumi.decodeInput(
        map['configOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpointProtocol: pulumi.decodeInput(
        map['endpointProtocol'],
        pulumi.decodeString,
      ),
      kerberosConfigs: pulumi.decodeInput(
        map['kerberosConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMetastoreServiceHiveMetastoreConfigKerberosConfig.fromMap,
        ),
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
