import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmEventbusProtoTaskMetadataCategory(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecifiedCategory("UNSPECIFIED_CATEGORY"),
  custom("CUSTOM"),
  flowControl("FLOW_CONTROL"),
  dataManipulation("DATA_MANIPULATION"),
  scripting("SCRIPTING"),
  connector("CONNECTOR"),
  hidden("HIDDEN"),
  cloudSystems("CLOUD_SYSTEMS"),
  customTaskTemplate("CUSTOM_TASK_TEMPLATE"),
  taskRecommendations("TASK_RECOMMENDATIONS");

  static EnterpriseCrmEventbusProtoTaskMetadataCategory fromValue(
    String value,
  ) => switch (value) {
    "UNSPECIFIED_CATEGORY" => .unspecifiedCategory,
    "CUSTOM" => .custom,
    "FLOW_CONTROL" => .flowControl,
    "DATA_MANIPULATION" => .dataManipulation,
    "SCRIPTING" => .scripting,
    "CONNECTOR" => .connector,
    "HIDDEN" => .hidden,
    "CLOUD_SYSTEMS" => .cloudSystems,
    "CUSTOM_TASK_TEMPLATE" => .customTaskTemplate,
    "TASK_RECOMMENDATIONS" => .taskRecommendations,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoTaskMetadataCategory value: $value',
    ),
  };
}
