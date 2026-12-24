import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether to setup logical replication on source server, if needed.
enum LogicalReplicationOnSourceServer(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("True"),
  false_("False");

  static LogicalReplicationOnSourceServer fromValue(String value) =>
      switch (value) {
        "True" => .true_,
        "False" => .false_,
        _ => throw ArgumentError(
          'Unknown LogicalReplicationOnSourceServer value: $value',
        ),
      };
}
