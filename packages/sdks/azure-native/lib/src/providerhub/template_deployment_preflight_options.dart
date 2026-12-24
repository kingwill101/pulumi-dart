import 'package:pulumi/pulumi.dart' as pulumi;

/// The preflight options.
enum TemplateDeploymentPreflightOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  validationRequests("ValidationRequests"),
  deploymentRequests("DeploymentRequests"),
  testOnly("TestOnly"),
  registeredOnly("RegisteredOnly");

  static TemplateDeploymentPreflightOptions fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "ValidationRequests" => .validationRequests,
        "DeploymentRequests" => .deploymentRequests,
        "TestOnly" => .testOnly,
        "RegisteredOnly" => .registeredOnly,
        _ => throw ArgumentError(
          'Unknown TemplateDeploymentPreflightOptions value: $value',
        ),
      };
}
