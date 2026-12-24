import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingress type for the default NginxIngressController custom resource
enum NginxIngressControllerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAnnotationControlled("AnnotationControlled"),
  valueExternal("External"),
  valueInternal("Internal"),
  valueNone("None");

  static NginxIngressControllerType fromValue(String value) => switch (value) {
    "AnnotationControlled" => .valueAnnotationControlled,
    "External" => .valueExternal,
    "Internal" => .valueInternal,
    "None" => .valueNone,
    _ => throw ArgumentError(
      'Unknown NginxIngressControllerType value: $value',
    ),
  };
}
