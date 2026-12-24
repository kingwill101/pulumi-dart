// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployer_vm_packages.dart';

/// Defines the OS and SAP Configurations for Deployment
class const OsSapConfiguration({
  /// The url and storage account ID where deployer VM packages are uploaded
  final pulumi.Input<DeployerVmPackages?>? deployerVmPackages,

  /// The FQDN to set for the SAP system
  final pulumi.Input<String?>? sapFqdn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployerVmPackages':
          ?pulumi.Input.mapOptionalInputValue<
            DeployerVmPackages,
            Map<String, dynamic>
          >(deployerVmPackages, (value) => value.toMap()),
      'sapFqdn': ?sapFqdn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployerVmPackages: pulumi.decodeOptionalObjectInput(
        map['deployerVmPackages'],
        DeployerVmPackages.fromMap,
      ),
      sapFqdn: pulumi.decodeOptionalInput(map['sapFqdn'], pulumi.decodeString),
    );
  }
}
