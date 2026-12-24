// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_signalrservice_get_signal_rcustom_domain_args_doc}
/// Arguments for getSignalRCustomDomain.
/// {@endtemplate}
/// {@macro pulumi_signalrservice_get_signal_rcustom_domain_args_doc}
class const GetSignalRCustomDomainArgs({
  /// Custom domain name.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
