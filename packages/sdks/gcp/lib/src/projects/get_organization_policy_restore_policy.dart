import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationPolicyRestorePolicy({
  /// May only be set to true. If set, then the default Policy is restored.
  required final pulumi.Input<bool> default_,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'default': default_};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeInput(map['default'], pulumi.decodeBool),
    );
  }
}
