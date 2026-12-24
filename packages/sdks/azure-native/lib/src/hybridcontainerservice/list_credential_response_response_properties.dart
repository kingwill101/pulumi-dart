// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_result_response.dart';

class const ListCredentialResponseResponseProperties({
  /// Base64-encoded Kubernetes configuration file.
  required final pulumi.Input<List<CredentialResultResponse>> kubeconfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubeconfigs':
          pulumi.Input.mapInputValue<
            List<CredentialResultResponse>,
            List<Map<String, dynamic>>
          >(
            kubeconfigs,
            (value) =>
                pulumi.Input.encodeList<
                  CredentialResultResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubeconfigs: pulumi.decodeInput(
        map['kubeconfigs'],
        (value) =>
            pulumi.decodeObjectList(value, CredentialResultResponse.fromMap),
      ),
    );
  }
}
