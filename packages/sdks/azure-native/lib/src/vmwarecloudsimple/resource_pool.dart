import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource pool model
class const ResourcePool({
  /// resource pool id (privateCloudId:vsphereId)
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
