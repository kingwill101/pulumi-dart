import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_vto_az_stack_hciprotected_item_model_custom_properties.dart';
import 'vmware_to_az_stack_hciprotected_item_model_custom_properties.dart';

/// Protected item model properties.
class const ProtectedItemModelProperties({
  /// Protected item model custom properties.
  required final pulumi.Input<dynamic> customProperties,

  /// Gets or sets the policy name.
  required final pulumi.Input<String> policyName,

  /// Gets or sets the replication extension name.
  required final pulumi.Input<String> replicationExtensionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customProperties': customProperties,
      'policyName': policyName,
      'replicationExtensionName': replicationExtensionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customProperties: pulumi.decodeInput(
        map['customProperties'],
        (value) => value,
      ),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      replicationExtensionName: pulumi.decodeInput(
        map['replicationExtensionName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'instanceType' wire property.
sealed class ProtectedItemModelPropertiesCustomPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromMap(Map<String, dynamic> map) => switch (map['instanceType']) {
    'HyperVToAzStackHCI' =>
      ProtectedItemModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIProtectedItemModelCustomProperties(
        HyperVToAzStackHCIProtectedItemModelCustomProperties.fromMap(map),
      ),
    'VMwareToAzStackHCI' =>
      ProtectedItemModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIProtectedItemModelCustomProperties(
        VMwareToAzStackHCIProtectedItemModelCustomProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProtectedItemModelPropertiesCustomPropertiesUnion discriminator',
    ),
  };
}

final class const ProtectedItemModelPropertiesCustomPropertiesUnionAsHyperVToAzStackHCIProtectedItemModelCustomProperties(
  final HyperVToAzStackHCIProtectedItemModelCustomProperties value,
) extends ProtectedItemModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'HyperVToAzStackHCI',
    ...value.toMap(),
  };
}

final class const ProtectedItemModelPropertiesCustomPropertiesUnionAsVMwareToAzStackHCIProtectedItemModelCustomProperties(
  final VMwareToAzStackHCIProtectedItemModelCustomProperties value,
) extends ProtectedItemModelPropertiesCustomPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'instanceType': 'VMwareToAzStackHCI',
    ...value.toMap(),
  };
}
