// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThreeTierVirtualInstanceThreeTierConfigurationResourceNamesDatabaseServerLoadBalancer({
  /// A list of Backend Pool names for the Load Balancer. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? backendPoolNames,

  /// A list of Frontend IP Configuration names. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? frontendIpConfigurationNames,

  /// A list of Health Probe names. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? healthProbeNames,

  /// The full resource name of the Load Balancer. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPoolNames': ?backendPoolNames,
      'frontendIpConfigurationNames': ?frontendIpConfigurationNames,
      'healthProbeNames': ?healthProbeNames,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPoolNames: pulumi.decodeOptionalInput(
        map['backendPoolNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      frontendIpConfigurationNames: pulumi.decodeOptionalInput(
        map['frontendIpConfigurationNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthProbeNames: pulumi.decodeOptionalInput(
        map['healthProbeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
