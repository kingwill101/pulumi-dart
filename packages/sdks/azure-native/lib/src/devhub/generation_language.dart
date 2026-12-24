import 'package:pulumi/pulumi.dart' as pulumi;

/// The programming language used.
enum GenerationLanguage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueClojure("clojure"),
  valueCsharp("csharp"),
  valueErlang("erlang"),
  valueGo("go"),
  valueGomodule("gomodule"),
  valueGradle("gradle"),
  valueJava("java"),
  valueJavascript("javascript"),
  valuePhp("php"),
  valuePython("python"),
  valueRuby("ruby"),
  valueRust("rust"),
  valueSwift("swift");

  static GenerationLanguage fromValue(String value) => switch (value) {
    "clojure" => .valueClojure,
    "csharp" => .valueCsharp,
    "erlang" => .valueErlang,
    "go" => .valueGo,
    "gomodule" => .valueGomodule,
    "gradle" => .valueGradle,
    "java" => .valueJava,
    "javascript" => .valueJavascript,
    "php" => .valuePhp,
    "python" => .valuePython,
    "ruby" => .valueRuby,
    "rust" => .valueRust,
    "swift" => .valueSwift,
    _ => throw ArgumentError('Unknown GenerationLanguage value: $value'),
  };
}
