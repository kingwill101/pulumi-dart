import 'package:pulumi/pulumi.dart' as pulumi;

enum LoggingComponentConfigEnableComponentsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  componentUnspecified("COMPONENT_UNSPECIFIED"),
  systemComponents("SYSTEM_COMPONENTS"),
  workloads("WORKLOADS"),
  apiserver("APISERVER"),
  scheduler("SCHEDULER"),
  controllerManager("CONTROLLER_MANAGER");

  static LoggingComponentConfigEnableComponentsItem fromValue(String value) =>
      switch (value) {
        "COMPONENT_UNSPECIFIED" => .componentUnspecified,
        "SYSTEM_COMPONENTS" => .systemComponents,
        "WORKLOADS" => .workloads,
        "APISERVER" => .apiserver,
        "SCHEDULER" => .scheduler,
        "CONTROLLER_MANAGER" => .controllerManager,
        _ => throw ArgumentError(
          'Unknown LoggingComponentConfigEnableComponentsItem value: $value',
        ),
      };
}
