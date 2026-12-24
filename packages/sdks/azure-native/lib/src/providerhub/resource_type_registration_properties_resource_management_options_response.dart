// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delete_dependency_response.dart';
import 'resource_type_registration_properties_resource_management_options_batch_provisioning_support_response.dart';
import 'resource_type_registration_properties_resource_management_options_nested_provisioning_support_response.dart';

/// Resource management options.
class const ResourceTypeRegistrationPropertiesResourceManagementOptionsResponse({
  /// Batch provisioning support.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceManagementOptionsBatchProvisioningSupportResponse?
  >?
  batchProvisioningSupport,

  /// Delete dependencies.
  final pulumi.Input<List<DeleteDependencyResponse>?>? deleteDependencies,

  /// Nested provisioning support.
  final pulumi.Input<
    ResourceTypeRegistrationPropertiesResourceManagementOptionsNestedProvisioningSupportResponse?
  >?
  nestedProvisioningSupport,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchProvisioningSupport':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceManagementOptionsBatchProvisioningSupportResponse,
            Map<String, dynamic>
          >(batchProvisioningSupport, (value) => value.toMap()),
      'deleteDependencies':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeleteDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            deleteDependencies,
            (value) =>
                pulumi.Input.encodeList<
                  DeleteDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nestedProvisioningSupport':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationPropertiesResourceManagementOptionsNestedProvisioningSupportResponse,
            Map<String, dynamic>
          >(nestedProvisioningSupport, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchProvisioningSupport: pulumi.decodeOptionalObjectInput(
        map['batchProvisioningSupport'],
        ResourceTypeRegistrationPropertiesResourceManagementOptionsBatchProvisioningSupportResponse
            .fromMap,
      ),
      deleteDependencies: pulumi.decodeOptionalInput(
        map['deleteDependencies'],
        (value) =>
            pulumi.decodeObjectList(value, DeleteDependencyResponse.fromMap),
      ),
      nestedProvisioningSupport: pulumi.decodeOptionalObjectInput(
        map['nestedProvisioningSupport'],
        ResourceTypeRegistrationPropertiesResourceManagementOptionsNestedProvisioningSupportResponse
            .fromMap,
      ),
    );
  }
}
