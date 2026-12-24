import 'package:pulumi/pulumi.dart' as pulumi;

/// The activation Mode of the service package
enum ServicePackageActivationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSharedProcess("SharedProcess"),
  valueExclusiveProcess("ExclusiveProcess");

  static ServicePackageActivationMode fromValue(String value) =>
      switch (value) {
        "SharedProcess" => .valueSharedProcess,
        "ExclusiveProcess" => .valueExclusiveProcess,
        _ => throw ArgumentError(
          'Unknown ServicePackageActivationMode value: $value',
        ),
      };
}
