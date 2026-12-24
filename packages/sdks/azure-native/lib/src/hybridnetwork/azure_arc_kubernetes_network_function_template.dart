// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_arc_kubernetes_helm_application.dart';

/// Azure Arc kubernetes network function template.
class const AzureArcKubernetesNetworkFunctionTemplate({
  /// Network function applications.
  final pulumi.Input<List<AzureArcKubernetesHelmApplication>?>?
  networkFunctionApplications,

  /// The network function type.
  /// Expected value is 'AzureArcKubernetes'.
  required final pulumi.Input<String> nfviType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionApplications':
          ?pulumi.Input.mapOptionalInputValue<
            List<AzureArcKubernetesHelmApplication>,
            List<Map<String, dynamic>>
          >(
            networkFunctionApplications,
            (value) =>
                pulumi.Input.encodeList<
                  AzureArcKubernetesHelmApplication,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nfviType': nfviType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFunctionApplications: pulumi.decodeOptionalInput(
        map['networkFunctionApplications'],
        (value) => pulumi.decodeObjectList(
          value,
          AzureArcKubernetesHelmApplication.fromMap,
        ),
      ),
      nfviType: pulumi.decodeInput(map['nfviType'], pulumi.decodeString),
    );
  }
}
