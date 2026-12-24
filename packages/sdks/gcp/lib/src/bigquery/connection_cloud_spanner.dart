// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionCloudSpanner({
  /// Cloud Spanner database in the form `project/instance/database'.
  required final pulumi.Input<String> database,

  /// Cloud Spanner database role for fine-grained access control. The Cloud Spanner admin should have provisioned the database role with appropriate permissions, such as `SELECT` and `INSERT`. Other users should only use roles provided by their Cloud Spanner admins. The database role name must start with a letter, and can only contain letters, numbers, and underscores. For more details, see https://cloud.google.com/spanner/docs/fgac-about.
  final pulumi.Input<String?>? databaseRole,

  /// Allows setting max parallelism per query when executing on Spanner independent compute resources. If unspecified, default values of parallelism are chosen that are dependent on the Cloud Spanner instance configuration. `useParallelism` and `useDataBoost` must be set when setting max parallelism.
  final pulumi.Input<int?>? maxParallelism,

  /// If set, the request will be executed via Spanner independent compute resources. `useParallelism` must be set when using data boost.
  final pulumi.Input<bool?>? useDataBoost,

  /// If parallelism should be used when reading from Cloud Spanner.
  final pulumi.Input<bool?>? useParallelism,

  /// (Optional, Deprecated)
  /// If the serverless analytics service should be used to read data from Cloud Spanner. `useParallelism` must be set when using serverless analytics.
  ///
  /// &gt; **Warning:** `useServerlessAnalytics` is deprecated and will be removed in a future major release. Use `useDataBoost` instead.
  final pulumi.Input<bool?>? useServerlessAnalytics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'databaseRole': ?databaseRole,
      'maxParallelism': ?maxParallelism,
      'useDataBoost': ?useDataBoost,
      'useParallelism': ?useParallelism,
      'useServerlessAnalytics': ?useServerlessAnalytics,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      databaseRole: pulumi.decodeOptionalInput(
        map['databaseRole'],
        pulumi.decodeString,
      ),
      maxParallelism: pulumi.decodeOptionalInput(
        map['maxParallelism'],
        pulumi.decodeInt,
      ),
      useDataBoost: pulumi.decodeOptionalInput(
        map['useDataBoost'],
        pulumi.decodeBool,
      ),
      useParallelism: pulumi.decodeOptionalInput(
        map['useParallelism'],
        pulumi.decodeBool,
      ),
      useServerlessAnalytics: pulumi.decodeOptionalInput(
        map['useServerlessAnalytics'],
        pulumi.decodeBool,
      ),
    );
  }
}
