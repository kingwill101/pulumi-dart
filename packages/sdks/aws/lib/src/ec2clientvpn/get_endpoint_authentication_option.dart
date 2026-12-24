// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEndpointAuthenticationOption({
  required final pulumi.Input<String> activeDirectoryId,
  required final pulumi.Input<String> rootCertificateChainArn,
  required final pulumi.Input<String> samlProviderArn,
  required final pulumi.Input<String> selfServiceSamlProviderArn,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectoryId': activeDirectoryId,
      'rootCertificateChainArn': rootCertificateChainArn,
      'samlProviderArn': samlProviderArn,
      'selfServiceSamlProviderArn': selfServiceSamlProviderArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectoryId: pulumi.decodeInput(
        map['activeDirectoryId'],
        pulumi.decodeString,
      ),
      rootCertificateChainArn: pulumi.decodeInput(
        map['rootCertificateChainArn'],
        pulumi.decodeString,
      ),
      samlProviderArn: pulumi.decodeInput(
        map['samlProviderArn'],
        pulumi.decodeString,
      ),
      selfServiceSamlProviderArn: pulumi.decodeInput(
        map['selfServiceSamlProviderArn'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
