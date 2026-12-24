// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providerhub_operation_by_provider_registration_args_doc}
/// The set of arguments for OperationByProviderRegistration.
/// {@endtemplate}
/// {@macro pulumi_providerhub_operation_by_provider_registration_args_doc}
class const OperationByProviderRegistrationArgs({
  /// The name of the resource provider hosted within ProviderHub.
  required final pulumi.Input<String> providerNamespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'providerNamespace': providerNamespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      providerNamespace: pulumi.decodeInput(
        map['providerNamespace'],
        pulumi.decodeString,
      ),
    );
  }
}
