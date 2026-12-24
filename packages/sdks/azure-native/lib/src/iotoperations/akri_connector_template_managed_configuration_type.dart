import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the managed configuration.
enum AkriConnectorTemplateManagedConfigurationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  imageConfiguration("ImageConfiguration"),
  statefulSetConfiguration("StatefulSetConfiguration");

  static AkriConnectorTemplateManagedConfigurationType fromValue(
    String value,
  ) => switch (value) {
    "ImageConfiguration" => .imageConfiguration,
    "StatefulSetConfiguration" => .statefulSetConfiguration,
    _ => throw ArgumentError(
      'Unknown AkriConnectorTemplateManagedConfigurationType value: $value',
    ),
  };
}
