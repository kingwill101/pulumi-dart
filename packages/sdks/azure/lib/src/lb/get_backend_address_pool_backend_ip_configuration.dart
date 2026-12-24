import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendAddressPoolBackendIpConfiguration({
  /// The ID of the Backend Address Pool.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
