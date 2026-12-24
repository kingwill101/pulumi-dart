import 'package:pulumi/pulumi.dart' as pulumi;

enum SoftwareConfigOptionalComponentsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  componentUnspecified("COMPONENT_UNSPECIFIED"),
  anaconda("ANACONDA"),
  docker("DOCKER"),
  druid("DRUID"),
  flink("FLINK"),
  hbase("HBASE"),
  hiveWebhcat("HIVE_WEBHCAT"),
  hudi("HUDI"),
  jupyter("JUPYTER"),
  presto("PRESTO"),
  trino("TRINO"),
  ranger("RANGER"),
  solr("SOLR"),
  zeppelin("ZEPPELIN"),
  zookeeper("ZOOKEEPER");

  static SoftwareConfigOptionalComponentsItem fromValue(String value) =>
      switch (value) {
        "COMPONENT_UNSPECIFIED" => .componentUnspecified,
        "ANACONDA" => .anaconda,
        "DOCKER" => .docker,
        "DRUID" => .druid,
        "FLINK" => .flink,
        "HBASE" => .hbase,
        "HIVE_WEBHCAT" => .hiveWebhcat,
        "HUDI" => .hudi,
        "JUPYTER" => .jupyter,
        "PRESTO" => .presto,
        "TRINO" => .trino,
        "RANGER" => .ranger,
        "SOLR" => .solr,
        "ZEPPELIN" => .zeppelin,
        "ZOOKEEPER" => .zookeeper,
        _ => throw ArgumentError(
          'Unknown SoftwareConfigOptionalComponentsItem value: $value',
        ),
      };
}
