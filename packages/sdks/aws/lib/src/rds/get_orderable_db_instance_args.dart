// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_get_orderable_db_instance_get_orderable_db_instance_args_doc}
/// Arguments for getOrderableDbInstance.
/// {@endtemplate}
/// {@macro pulumi_rds_get_orderable_db_instance_get_orderable_db_instance_args_doc}
class const GetOrderableDbInstanceArgs({
  /// Availability zone group.
  final pulumi.Input<String?>? availabilityZoneGroup,

  /// DB engine. Engine values include `aurora`, `aurora-mysql`, `aurora-postgresql`, `docdb`, `mariadb`, `mysql`, `neptune`, `oracle-ee`, `oracle-se`, `oracle-se1`, `oracle-se2`, `postgres`, `sqlserver-ee`, `sqlserver-ex`, `sqlserver-se`, and `sqlserver-web`.
  required final pulumi.Input<String> engine,

  /// When set to `true`, the data source attempts to return the most recent version matching the other criteria you provide. You must use `engineLatestVersion` with `preferredInstanceClasses` and/or `preferredEngineVersions`. Using `engineLatestVersion` will avoid `multiple RDS DB Instance Classes` errors. If you use `engineLatestVersion` with `preferredInstanceClasses`, the data source returns the latest version for the _first_ matching instance class (instance class priority). **Note:** The data source uses a best-effort approach at selecting the latest version but due to the complexity of version identifiers across engines, using `engineLatestVersion` may _not_ return the latest version in every situation.
  final pulumi.Input<bool?>? engineLatestVersion,

  /// Version of the DB engine. If none is provided, the data source tries to use the AWS-defined default version that matches any other criteria.
  final pulumi.Input<String?>? engineVersion,

  /// DB instance class. Examples of classes are `db.m3.2xlarge`, `db.t2.small`, and `db.m3.medium`.
  final pulumi.Input<String?>? instanceClass,

  /// License model. Examples of license models are `general-public-license`, `bring-your-own-license`, and `amazon-license`.
  final pulumi.Input<String?>? licenseModel,

  /// Ordered list of preferred RDS DB instance engine versions. When `engineLatestVersion` is not set, the data source will return the first match in this list that matches any other criteria. If the data source finds no preferred matches or multiple matches without `engineLatestVersion`, it returns an error. **CAUTION:** We don't recommend using `preferredEngineVersions` without `preferredInstanceClasses` since the data source returns an arbitrary `instanceClass` based on the first one AWS returns that matches the engine version and any other criteria.
  final pulumi.Input<List<String>?>? preferredEngineVersions,

  /// Ordered list of preferred RDS DB instance classes. The data source will return the first match in this list that matches any other criteria. If the data source finds no preferred matches or multiple matches without `engineLatestVersion`, it returns an error. If you use `preferredInstanceClasses` without `preferredEngineVersions` or `engineLatestVersion`, the data source returns an arbitrary `engineVersion` based on the first one AWS returns matching the instance class and any other criteria.
  final pulumi.Input<List<String>?>? preferredInstanceClasses,

  /// Whether a DB instance can have a read replica.
  final pulumi.Input<bool?>? readReplicaCapable,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Storage types. Examples of storage types are `standard`, `io1`, `gp2`, and `aurora`.
  final pulumi.Input<String?>? storageType,

  /// Use to limit results to engine modes such as `provisioned`.
  final pulumi.Input<List<String>?>? supportedEngineModes,

  /// Use to limit results to network types `IPV4` or `DUAL`.
  final pulumi.Input<List<String>?>? supportedNetworkTypes,

  /// Whether to limit results to instances that support clusters.
  final pulumi.Input<bool?>? supportsClusters,

  /// Enable this to ensure a DB instance supports Enhanced Monitoring at intervals from 1 to 60 seconds.
  final pulumi.Input<bool?>? supportsEnhancedMonitoring,

  /// Enable this to ensure a DB instance supports Aurora global databases with a specific combination of other DB engine attributes.
  final pulumi.Input<bool?>? supportsGlobalDatabases,

  /// Enable this to ensure a DB instance supports IAM database authentication.
  final pulumi.Input<bool?>? supportsIamDatabaseAuthentication,

  /// Enable this to ensure a DB instance supports provisioned IOPS.
  final pulumi.Input<bool?>? supportsIops,

  /// Enable this to ensure a DB instance supports Kerberos Authentication.
  final pulumi.Input<bool?>? supportsKerberosAuthentication,

  /// Whether to limit results to instances that are multi-AZ capable.
  final pulumi.Input<bool?>? supportsMultiAz,

  /// Enable this to ensure a DB instance supports Performance Insights.
  final pulumi.Input<bool?>? supportsPerformanceInsights,

  /// Enable this to ensure Amazon RDS can automatically scale storage for DB instances that use the specified DB instance class.
  final pulumi.Input<bool?>? supportsStorageAutoscaling,

  /// Enable this to ensure a DB instance supports encrypted storage.
  final pulumi.Input<bool?>? supportsStorageEncryption,

  /// Boolean that indicates whether to show only VPC or non-VPC offerings.
  final pulumi.Input<bool?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZoneGroup': ?availabilityZoneGroup,
      'engine': engine,
      'engineLatestVersion': ?engineLatestVersion,
      'engineVersion': ?engineVersion,
      'instanceClass': ?instanceClass,
      'licenseModel': ?licenseModel,
      'preferredEngineVersions': ?preferredEngineVersions,
      'preferredInstanceClasses': ?preferredInstanceClasses,
      'readReplicaCapable': ?readReplicaCapable,
      'region': ?region,
      'storageType': ?storageType,
      'supportedEngineModes': ?supportedEngineModes,
      'supportedNetworkTypes': ?supportedNetworkTypes,
      'supportsClusters': ?supportsClusters,
      'supportsEnhancedMonitoring': ?supportsEnhancedMonitoring,
      'supportsGlobalDatabases': ?supportsGlobalDatabases,
      'supportsIamDatabaseAuthentication': ?supportsIamDatabaseAuthentication,
      'supportsIops': ?supportsIops,
      'supportsKerberosAuthentication': ?supportsKerberosAuthentication,
      'supportsMultiAz': ?supportsMultiAz,
      'supportsPerformanceInsights': ?supportsPerformanceInsights,
      'supportsStorageAutoscaling': ?supportsStorageAutoscaling,
      'supportsStorageEncryption': ?supportsStorageEncryption,
      'vpc': ?vpc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZoneGroup: pulumi.decodeOptionalInput(
        map['availabilityZoneGroup'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      engineLatestVersion: pulumi.decodeOptionalInput(
        map['engineLatestVersion'],
        pulumi.decodeBool,
      ),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      instanceClass: pulumi.decodeOptionalInput(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      licenseModel: pulumi.decodeOptionalInput(
        map['licenseModel'],
        pulumi.decodeString,
      ),
      preferredEngineVersions: pulumi.decodeOptionalInput(
        map['preferredEngineVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      preferredInstanceClasses: pulumi.decodeOptionalInput(
        map['preferredInstanceClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readReplicaCapable: pulumi.decodeOptionalInput(
        map['readReplicaCapable'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      supportedEngineModes: pulumi.decodeOptionalInput(
        map['supportedEngineModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedNetworkTypes: pulumi.decodeOptionalInput(
        map['supportedNetworkTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportsClusters: pulumi.decodeOptionalInput(
        map['supportsClusters'],
        pulumi.decodeBool,
      ),
      supportsEnhancedMonitoring: pulumi.decodeOptionalInput(
        map['supportsEnhancedMonitoring'],
        pulumi.decodeBool,
      ),
      supportsGlobalDatabases: pulumi.decodeOptionalInput(
        map['supportsGlobalDatabases'],
        pulumi.decodeBool,
      ),
      supportsIamDatabaseAuthentication: pulumi.decodeOptionalInput(
        map['supportsIamDatabaseAuthentication'],
        pulumi.decodeBool,
      ),
      supportsIops: pulumi.decodeOptionalInput(
        map['supportsIops'],
        pulumi.decodeBool,
      ),
      supportsKerberosAuthentication: pulumi.decodeOptionalInput(
        map['supportsKerberosAuthentication'],
        pulumi.decodeBool,
      ),
      supportsMultiAz: pulumi.decodeOptionalInput(
        map['supportsMultiAz'],
        pulumi.decodeBool,
      ),
      supportsPerformanceInsights: pulumi.decodeOptionalInput(
        map['supportsPerformanceInsights'],
        pulumi.decodeBool,
      ),
      supportsStorageAutoscaling: pulumi.decodeOptionalInput(
        map['supportsStorageAutoscaling'],
        pulumi.decodeBool,
      ),
      supportsStorageEncryption: pulumi.decodeOptionalInput(
        map['supportsStorageEncryption'],
        pulumi.decodeBool,
      ),
      vpc: pulumi.decodeOptionalInput(map['vpc'], pulumi.decodeBool),
    );
  }
}
