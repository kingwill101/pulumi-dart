import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderExternalCredentials({
  required final pulumi.Input<String> audience,
  required final pulumi.Input<String> identityToken,
  required final pulumi.Input<String> serviceAccountEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': audience,
      'identityToken': identityToken,
      'serviceAccountEmail': serviceAccountEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeInput(map['audience'], pulumi.decodeString),
      identityToken: pulumi.decodeInput(
        map['identityToken'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
