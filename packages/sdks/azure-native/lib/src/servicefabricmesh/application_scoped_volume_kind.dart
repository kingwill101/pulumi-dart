import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the application-scoped volume kind.
enum ApplicationScopedVolumeKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueServiceFabricVolumeDisk("ServiceFabricVolumeDisk");

  static ApplicationScopedVolumeKind fromValue(String value) => switch (value) {
    "ServiceFabricVolumeDisk" => .valueServiceFabricVolumeDisk,
    _ => throw ArgumentError(
      'Unknown ApplicationScopedVolumeKind value: $value',
    ),
  };
}
