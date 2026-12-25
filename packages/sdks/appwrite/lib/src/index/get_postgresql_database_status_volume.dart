import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPostgresqlDatabaseStatusVolume({
  /// The available storage space.
  required final pulumi.Input<String> available,

  /// Whether the volume is mounted.
  required final pulumi.Input<bool> mounted,

  /// The mount path.
  required final pulumi.Input<String> path,

  /// The percentage of storage used.
  required final pulumi.Input<String> usedPercent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'mounted': mounted,
      'path': path,
      'usedPercent': usedPercent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeString),
      mounted: pulumi.decodeInput(map['mounted'], pulumi.decodeBool),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      usedPercent: pulumi.decodeInput(map['usedPercent'], pulumi.decodeString),
    );
  }
}
