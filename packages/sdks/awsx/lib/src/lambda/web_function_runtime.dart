import 'package:pulumi/pulumi.dart' as pulumi;

enum WebFunctionRuntime(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nodeJS24X("nodejs24.x"),
  nODEJSLATEST("nodejs-latest");

  static WebFunctionRuntime fromValue(String value) => switch (value) {
    "nodejs24.x" => .nodeJS24X,
    "nodejs-latest" => .nODEJSLATEST,
    _ => throw ArgumentError('Unknown WebFunctionRuntime value: $value'),
  };
}
