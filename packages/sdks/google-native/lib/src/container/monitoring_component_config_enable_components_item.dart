import 'package:pulumi/pulumi.dart' as pulumi;

enum MonitoringComponentConfigEnableComponentsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  componentUnspecified("COMPONENT_UNSPECIFIED"),
  systemComponents("SYSTEM_COMPONENTS"),
  apiserver("APISERVER"),
  scheduler("SCHEDULER"),
  controllerManager("CONTROLLER_MANAGER"),
  storage("STORAGE"),
  hpa("HPA"),
  pod("POD"),
  daemonset("DAEMONSET"),
  deployment("DEPLOYMENT"),
  statefulset("STATEFULSET");

  static MonitoringComponentConfigEnableComponentsItem fromValue(
    String value,
  ) => switch (value) {
    "COMPONENT_UNSPECIFIED" => .componentUnspecified,
    "SYSTEM_COMPONENTS" => .systemComponents,
    "APISERVER" => .apiserver,
    "SCHEDULER" => .scheduler,
    "CONTROLLER_MANAGER" => .controllerManager,
    "STORAGE" => .storage,
    "HPA" => .hpa,
    "POD" => .pod,
    "DAEMONSET" => .daemonset,
    "DEPLOYMENT" => .deployment,
    "STATEFULSET" => .statefulset,
    _ => throw ArgumentError(
      'Unknown MonitoringComponentConfigEnableComponentsItem value: $value',
    ),
  };
}
