import 'package:pulumi/pulumi.dart' as pulumi;

/// Type specifies the type of the Kubernetes secret object, e.g. "Opaque" or"kubernetes.io/tls". The controller must have permission to create secrets of the specified type.
enum KubernetesSecretType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  opaque("Opaque"),
  tls("kubernetes.io/tls");

  static KubernetesSecretType fromValue(String value) => switch (value) {
    "Opaque" => .opaque,
    "kubernetes.io/tls" => .tls,
    _ => throw ArgumentError('Unknown KubernetesSecretType value: $value'),
  };
}
