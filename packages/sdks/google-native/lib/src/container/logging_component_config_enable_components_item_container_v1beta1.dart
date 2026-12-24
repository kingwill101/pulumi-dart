import 'package:pulumi/pulumi.dart' as pulumi;

enum LoggingComponentConfigEnableComponentsItemContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  componentUnspecified("COMPONENT_UNSPECIFIED"),
  systemComponents("SYSTEM_COMPONENTS"),
  workloads("WORKLOADS"),
  apiserver("APISERVER"),
  scheduler("SCHEDULER"),
  controllerManager("CONTROLLER_MANAGER");

  static LoggingComponentConfigEnableComponentsItemContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "COMPONENT_UNSPECIFIED" => .componentUnspecified,
    "SYSTEM_COMPONENTS" => .systemComponents,
    "WORKLOADS" => .workloads,
    "APISERVER" => .apiserver,
    "SCHEDULER" => .scheduler,
    "CONTROLLER_MANAGER" => .controllerManager,
    _ => throw ArgumentError(
      'Unknown LoggingComponentConfigEnableComponentsItemContainerV1beta1 value: $value',
    ),
  };
}
