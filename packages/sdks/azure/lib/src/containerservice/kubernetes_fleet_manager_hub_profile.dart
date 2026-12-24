// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesFleetManagerHubProfile({
  required final pulumi.Input<String> dnsPrefix,
  final pulumi.Input<String?>? fqdn,
  final pulumi.Input<String?>? kubernetesVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsPrefix': dnsPrefix,
      'fqdn': ?fqdn,
      'kubernetesVersion': ?kubernetesVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsPrefix: pulumi.decodeInput(map['dnsPrefix'], pulumi.decodeString),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      kubernetesVersion: pulumi.decodeOptionalInput(
        map['kubernetesVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
