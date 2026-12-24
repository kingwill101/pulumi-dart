import 'package:pulumi/pulumi.dart' as pulumi;

enum SoftwareConfigOptionalComponentsItemDataprocV1beta2(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  componentUnspecified("COMPONENT_UNSPECIFIED"),
  anaconda("ANACONDA"),
  docker("DOCKER"),
  druid("DRUID"),
  flink("FLINK"),
  hbase("HBASE"),
  hiveWebhcat("HIVE_WEBHCAT"),
  jupyter("JUPYTER"),
  kerberos("KERBEROS"),
  presto("PRESTO"),
  ranger("RANGER"),
  solr("SOLR"),
  zeppelin("ZEPPELIN"),
  zookeeper("ZOOKEEPER");

  static SoftwareConfigOptionalComponentsItemDataprocV1beta2 fromValue(
    String value,
  ) => switch (value) {
    "COMPONENT_UNSPECIFIED" => .componentUnspecified,
    "ANACONDA" => .anaconda,
    "DOCKER" => .docker,
    "DRUID" => .druid,
    "FLINK" => .flink,
    "HBASE" => .hbase,
    "HIVE_WEBHCAT" => .hiveWebhcat,
    "JUPYTER" => .jupyter,
    "KERBEROS" => .kerberos,
    "PRESTO" => .presto,
    "RANGER" => .ranger,
    "SOLR" => .solr,
    "ZEPPELIN" => .zeppelin,
    "ZOOKEEPER" => .zookeeper,
    _ => throw ArgumentError(
      'Unknown SoftwareConfigOptionalComponentsItemDataprocV1beta2 value: $value',
    ),
  };
}
