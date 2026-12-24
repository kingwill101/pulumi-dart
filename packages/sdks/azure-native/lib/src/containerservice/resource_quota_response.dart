// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource quota for the namespace.
class const ResourceQuotaResponse({
  /// CPU limit of the namespace in one-thousandth CPU form. See [CPU resource units](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/#meaning-of-cpu) for more details.
  final pulumi.Input<String?>? cpuLimit,

  /// CPU request of the namespace in one-thousandth CPU form. See [CPU resource units](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/#meaning-of-cpu) for more details.
  final pulumi.Input<String?>? cpuRequest,

  /// Memory limit of the namespace in the power-of-two equivalents form: Ei, Pi, Ti, Gi, Mi, Ki. See [Memory resource units](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/#meaning-of-memory) for more details.
  final pulumi.Input<String?>? memoryLimit,

  /// Memory request of the namespace in the power-of-two equivalents form: Ei, Pi, Ti, Gi, Mi, Ki. See [Memory resource units](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/#meaning-of-memory) for more details.
  final pulumi.Input<String?>? memoryRequest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuLimit': ?cpuLimit,
      'cpuRequest': ?cpuRequest,
      'memoryLimit': ?memoryLimit,
      'memoryRequest': ?memoryRequest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuLimit: pulumi.decodeOptionalInput(
        map['cpuLimit'],
        pulumi.decodeString,
      ),
      cpuRequest: pulumi.decodeOptionalInput(
        map['cpuRequest'],
        pulumi.decodeString,
      ),
      memoryLimit: pulumi.decodeOptionalInput(
        map['memoryLimit'],
        pulumi.decodeString,
      ),
      memoryRequest: pulumi.decodeOptionalInput(
        map['memoryRequest'],
        pulumi.decodeString,
      ),
    );
  }
}
