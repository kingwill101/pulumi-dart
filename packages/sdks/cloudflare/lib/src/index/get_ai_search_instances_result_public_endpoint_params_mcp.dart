import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchInstancesResultPublicEndpointParamsMcp({
  required final pulumi.Input<String> description,
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
